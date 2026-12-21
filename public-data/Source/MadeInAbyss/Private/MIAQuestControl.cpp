#include "MIAQuestControl.h"
#include "MIAGameInstance.h"
#include "MIAFlagManagerSubsystem.h"
#include "MIACharacterStatus.h"
#include "MIADatabaseFunctionLibrary.h"
#include "MIAStatusFunctionLibrary.h"
#include "MIABackPackComponent.h"
#include "ListCursor.h"

UMIAQuestControl::UMIAQuestControl() {
    this->QuestReleaseFlags.AddDefaulted(56);
    this->QuestDisplayFlags.AddDefaulted(56);
}

void UMIAQuestControl::UpdateQuestTabInfo(FSimpleTabInfo& Tab, const bool bUpdate, const EQuestTabKind Kind) {
    Tab.IdList.Reset();
    auto Rows = UMIADatabaseFunctionLibrary::ReadRows<FMIAQuestInfo>(TEXT("QuestInfomation"));
    Rows.StableSort([](const FMIAQuestInfo& A, const FMIAQuestInfo& B){ return A.SortId < B.SortId; });
    for (const auto& Row : Rows) {
        if ((Row.KindIcon == EQuestKindIcon::QKI_Main) != (Kind == EQuestTabKind::QTK_Main)) continue;
        if (Row.ID >= 0 && QuestDisplayFlags.IsValidIndex(Row.ID/8) && (QuestDisplayFlags[Row.ID/8] & (1 << (Row.ID & 7)))) Tab.IdList.Add(Row.ID);
    }
    if (bUpdate && Tab.ListCursor) Tab.ListCursor->Initialize(Tab.IdList.Num(), Tab.ListCursor->GetPageSize(), Tab.ListCursor->GetListIndex());
}

bool UMIAQuestControl::OrderQuest(const int32 ID) {
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Game || Game->HasOrderQuest(ID) || !IsReleasedQuest(ID)) return false;
    Game->AddQuest(ID);
    return Game->HasOrderQuest(ID);
}

void UMIAQuestControl::ListDecideFunc(const int32 ID, ECUHDecideKind& DecideKind) {
    auto* Game = UMIAGameInstance::GetGameInstance();
    DecideKind = ECUHDecideKind::Error;
    if (!Game) return;
    if (!Game->HasOrderQuest(ID)) {
        if (IsReleasedQuest(ID)) DecideKind = ECUHDecideKind::Receive;
    } else if (Game->CanClearOrderQuest(ID)) DecideKind = ECUHDecideKind::Liquidate;
    else if (bUnionMode) DecideKind = ECUHDecideKind::Cancel;
}

void UMIAQuestControl::LiquidateQuest(const int32 ID, const bool bSubtraction) {
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Game || !Game->CanClearOrderQuest(ID)) return;
    const auto Row = UMIADatabaseFunctionLibrary::GetMIAQuestInfo(ID);
    auto Pack = Game->BackPackContents;
    auto Important = Game->ImportantBag;
    if (bSubtraction) for (auto Need : Row.TargetItems) {
        Need.Num -= Pack.Take(Need.ID, Need.Num);
        if (Need.Num > 0 && Important.Take(Need.ID,Need.Num) < Need.Num) return;
    }
    for (const auto& Reward : Row.RewardItems) {
        if (!Reward.ID || Reward.Num <= 0) continue;
        if (UMIADatabaseFunctionLibrary::IsImportantItem(Reward.ID)) { if (!Important.Put(Reward)) return; }
        else if (!Pack.Put(Reward)) return;
    }
    Game->BackPackContents = Pack;
    Game->ImportantBag = Important;
    Game->Money += Row.RewardMoney;
    auto& Manager = Game->PlayerAttribute.ExplorerManager;
    UMIAStatusFunctionLibrary::CalcExplorerLv(Manager.Level, Manager.Experiences, Row.RewardExperiences, Manager.Level, Manager.Experiences);
    if (auto* Flags = Game->GetFlagManager()) {
        if (ID >= 0 && ID < 65536) {
            if (!Flags->QuestClearFlags.IsValidIndex(ID/8)) Flags->QuestClearFlags.SetNumZeroed(ID/8+1);
            Flags->QuestClearFlags[ID/8] |= 1 << (ID & 7);
        }
    }
    CancelQuest(ID);
}

bool UMIAQuestControl::IsReleasedQuest(const int32 ID) const {
    return ID >= 0 && QuestReleaseFlags.IsValidIndex(ID/8) && (QuestReleaseFlags[ID/8] & (1 << (ID & 7))) != 0;
}

bool UMIAQuestControl::IsQuestTearmsTarget(const int32 ID) const {
    return UMIADatabaseFunctionLibrary::GetMIAQuestInfo(ID).ClearTermsText.IsEmpty();
}

bool UMIAQuestControl::IsNewDisplay(const int32 ID) const {
    return ID >= 0 && QuestDisplayFlags.IsValidIndex(ID / 8)
        && (QuestDisplayFlags[ID / 8] & (1u << (ID & 7))) != 0;
}

void UMIAQuestControl::Initialize(UMIACharacterStatus* InStatus, UObject* InBackPack, const bool bInIsAbyss, const bool bInIsUnion) {
    QuestStatus = InStatus;
    QuestPack = InBackPack;
    bQuestAbyss = bInIsAbyss;
    bUnionMode = bInIsUnion;
    QuestReleaseFlags.Reset();
    QuestDisplayFlags.Reset();
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Game) return;
    auto* Flags = Game->GetFlagManager();
    for (const auto& Quest : UMIADatabaseFunctionLibrary::ReadRows<FMIAQuestInfo>(TEXT("QuestInfomation"))) {
        if (Quest.ID <= 0 || Quest.ID > 65535) continue;
        int32 Byte = Quest.ID/8;
        if (!QuestDisplayFlags.IsValidIndex(Byte)) {
            QuestDisplayFlags.SetNumZeroed(Byte + 1);
            QuestReleaseFlags.SetNumZeroed(Byte + 1);
        }
        const uint8 Bit = 1u << (Quest.ID & 7);
        if (Quest.Whistle > Game->PlayerAttribute.Whistle) continue;
        if (Quest.ClearedId > 0 && (!Flags || !Flags->IsClearedQuest(Quest.ClearedId))) continue;
        QuestDisplayFlags[Byte] |= Bit;
        if (Quest.bRepeatFlg || !Flags || !Flags->IsClearedQuest(Quest.ID)) QuestReleaseFlags[Byte] |= Bit;
    }
}

TArray<FMIADrawTargetInfo> UMIAQuestControl::GetQuestTarget(const int32 ID) const {
    TArray<FMIADrawTargetInfo> Result;
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Game) return Result;
    const auto Quest = UMIADatabaseFunctionLibrary::GetMIAQuestInfo(ID);
    const auto* Bag = Cast<UMIABackPackComponent>(QuestPack.Get());
    for (const auto& Need : Quest.TargetItems) {
        FMIADrawTargetInfo Entry;
        Entry.ID = Need.ID;
        Entry.Name = UMIADatabaseFunctionLibrary::GetItemName(Need.ID);
        Entry.MaxNum = Need.Num;
        Entry.Num = (Bag ? Bag->BackPack : Game->BackPackContents).Units(Need.ID) + Game->ImportantBag.Units(Need.ID);
        Result.Add(Entry);
    }
    for (int32 I = 0; I < Quest.TargetEnemies.Num(); ++I) {
        FMIADrawTargetInfo Entry;
        Entry.ID = Quest.TargetEnemies[I].ID;
        Entry.Name = UMIADatabaseFunctionLibrary::GetMIAMonsterInfomation(Entry.ID).Name;
        Entry.Num = Game->GetOrderQuestWork(ID, I);
        Entry.MaxNum = Quest.TargetEnemies[I].Num;
        Result.Add(Entry);
    }
    return Result;
}

void UMIAQuestControl::GetQuestListState(const int32 ID, bool& bNewed, ECUHInfoIcon& Icon) {
    auto* Game = UMIAGameInstance::GetGameInstance();
    auto* Flags = Game ? Game->GetFlagManager() : nullptr;
    bNewed = Flags && ID >= 0 && Flags->QuestNewFlags.IsValidIndex(ID/8) && (Flags->QuestNewFlags[ID/8] & (1 << (ID & 7)));
    Icon = ECUHInfoIcon::CII_Hide;
    if (Game && Game->CanClearOrderQuest(ID)) Icon = ECUHInfoIcon::CII_Clear;
    else if (Game && Game->HasOrderQuest(ID)) Icon = ECUHInfoIcon::CII_Receive;
}

void UMIAQuestControl::GetQuestListInfo(const int32 ID, EQuestKindIcon& IcKind, bool& bCleared) {
    auto* Game = UMIAGameInstance::GetGameInstance();
    auto* Flags = Game ? Game->GetFlagManager() : nullptr;
    IcKind = UMIADatabaseFunctionLibrary::GetMIAQuestInfo(ID).KindIcon;
    bCleared = Flags && Flags->IsClearedQuest(ID);
}

void UMIAQuestControl::GetExplorerInfo(int32& Lv, int32& Exp, EWhistleRank& Whistle) {
    const auto* Game = UMIAGameInstance::GetGameInstance();
    const auto* Attr = bQuestAbyss && QuestStatus.IsValid() ? &QuestStatus->Attribute : Game ? &Game->PlayerAttribute : nullptr;
    Lv = Attr ? Attr->ExplorerManager.Level : 0;
    Exp = Attr ? Attr->ExplorerManager.Experiences : 0;
    Whistle = Attr ? Attr->Whistle : EWhistleRank(0);
}

void UMIAQuestControl::CreateQuestTabInfo(const EQuestTabKind Kind, UObject* Owner, const int32 InPageSize, const int32 AttentionId, FSimpleTabInfo& TabInfo, bool& bChangeIndex) {
    TabInfo.ListCursor = NewObject<UListCursor>(Owner ? Owner : this);
    TabInfo.ListCursor->Initialize(0, InPageSize, 0);
    UpdateQuestTabInfo(TabInfo, true, Kind);
    int32 Focus = TabInfo.IdList.IndexOfByKey(AttentionId);
    bChangeIndex = Focus != INDEX_NONE;
    if (bChangeIndex) TabInfo.ListCursor->SetListIndex(Focus);
}

FSimpleTabInfo UMIAQuestControl::CreateAcceptQuestList(UObject* Owner, const int32 InPageSize, const int32 InListIndex) {
    FSimpleTabInfo Tab;
    if (auto* Game = UMIAGameInstance::GetGameInstance()) for (const auto& Quest : Game->QuestManager.OrderQuests) Tab.IdList.Add(Quest.ID);
    Tab.ListCursor = NewObject<UListCursor>(Owner ? Owner : this);
    Tab.ListCursor->Initialize(Tab.IdList.Num(), InPageSize, InListIndex);
    return Tab;
}

bool UMIAQuestControl::CancelQuest(const int32 ID) {
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Game) return false;
    const bool Removed = Game->QuestManager.OrderQuests.RemoveAll([ID](const FMIAOrderQuestInfo& Q){ return Q.ID == ID; }) > 0;
    if (Removed) Game->UpdateQuestMark();
    return Removed;
}


