#include "MIAPictureBookControl.h"
#include "MIADatabaseFunctionLibrary.h"
#include "MIAGameInstance.h"
#include "MIAFlagManagerSubsystem.h"
#include "MIAPictureBookInfo.h"
#include "ListCursor.h"
#include "MIAMenuFunctionLibrary.h"
#include "MIAMonsterInfomation.h"
#include "MIAMonsterCollectInfo.h"

UMIAPictureBookControl::UMIAPictureBookControl() {
}

void UMIAPictureBookControl::ReleasedNewCategoryOff(const uint8 InCategory) {
    auto* Game = UMIAGameInstance::GetGameInstance();
    auto* Flags = Game ? Game->GetFlagManager() : nullptr;
    if (!Flags) return;
    if (InCategory == 0) {
        Flags->PBFishNewFlags.Init(0, Flags->PBFishNewFlags.Num());
        Flags->PBMonsterNewFlags.Init(0, Flags->PBMonsterNewFlags.Num());
    } else if (InCategory == 1) Flags->PBCharaNewFlags.Init(0, Flags->PBCharaNewFlags.Num());
    else if (TabInfos.IsValidIndex(InCategory)) for (int32 Id : TabInfos[InCategory].Items) {
        int32 Bit = UMIADatabaseFunctionLibrary::GetItemIndex(Id);
        if (Bit >= 0 && Flags->PBItemNewFlags.IsValidIndex(Bit/8)) Flags->PBItemNewFlags[Bit/8] &= ~(1 << (Bit & 7));
    }
}

bool UMIAPictureBookControl::PrevTab(const bool IsLoop) {
    if (TabInfos.Num() < 2 || (!IsLoop && ActiveTab == 0)) return false;
    ActiveTab = (ActiveTab + TabInfos.Num() + (-1)) % TabInfos.Num();
    return true;
}

bool UMIAPictureBookControl::PrevOpenItem(const bool IsLoop) {
    return StepOpen(-1, IsLoop);
}

bool UMIAPictureBookControl::NextTab(const bool IsLoop) {
    if (TabInfos.Num() < 2 || (!IsLoop && ActiveTab == TabInfos.Num()-1)) return false;
    ActiveTab = (ActiveTab + TabInfos.Num() + (1)) % TabInfos.Num();
    return true;
}

bool UMIAPictureBookControl::NextOpenItem(const bool IsLoop) {
    return StepOpen(1, IsLoop);
}

bool UMIAPictureBookControl::IsReleasedNewListItem(const int32 Index) const {
    const auto* Game = UMIAGameInstance::GetGameInstance();
    const auto* Flags = Game ? Game->GetFlagManager() : nullptr;
    if (!Flags || !IsReleasedListItem(Index)) return false;
    const int32 Id = GetListItemId(Index);
    const bool Fish = ActiveTab == 0 && Id >= 2000;
    const auto& Bits = ActiveTab == 0 ? (Fish ? Flags->PBFishNewFlags : Flags->PBMonsterNewFlags) : ActiveTab == 1 ? Flags->PBCharaNewFlags : Flags->PBItemNewFlags;
    const int32 Bit = ActiveTab == 0 ? (Fish ? Id / 10 % 100 : UMIADatabaseFunctionLibrary::GetMIAMonsterInfomation(Id).CollectIndex) : ActiveTab == 1 ? Id : UMIADatabaseFunctionLibrary::GetItemIndex(Id);
    return Bit >= 0 && Bits.IsValidIndex(Bit/8) && (Bits[Bit/8] & (1 << (Bit & 7))) != 0;
}

bool UMIAPictureBookControl::IsReleasedListItem(const int32 Index) const {
    return IsReleasedList(Index == INDEX_NONE ? GetListIndex() : Index);
}

bool UMIAPictureBookControl::IsReleasedList(const int32 Index) const {
    if (!TabInfos.IsValidIndex(ActiveTab)) return false;
    const auto& Bits = TabInfos[ActiveTab].ReleaseFlags;
    return Index >= 0 && Bits.IsValidIndex(Index/8) && (Bits[Index/8] & (1 << (Index & 7))) != 0;
}

bool UMIAPictureBookControl::IsReleasedCategoryItem(const uint8 Category, const int32 Index) const {
    const int32 Tab = Category == 255 ? ActiveTab : int32(Category);
    const int32 Slot = Index == INDEX_NONE ? GetListIndex() : Index;
    if (Slot < 0 || !TabInfos.IsValidIndex(Tab)) return false;
    const auto& Flags = TabInfos[Tab].ReleaseFlags;
    return Flags.IsValidIndex(Slot / 8) && (Flags[Slot / 8] & (1u << (Slot & 7))) != 0;
}

void UMIAPictureBookControl::Initialize(UObject* Owner, const int32 InTabIndex, const int32 InPageSize) {
    TabInfos.Reset();
    TabInfos.SetNum(4);
    ActiveTab = FMath::Clamp(InTabIndex, 0, 3);
    const auto* Game = UMIAGameInstance::GetGameInstance();
    const auto* Flags = Game ? Game->GetFlagManager() : nullptr;
    for (const auto& Info : UMIADatabaseFunctionLibrary::ReadRows<FMIAPictureBookInfo>(TEXT("PBProtistInfo"))) TabInfos[0].Items.Add(Info.ID);
    for (const auto& Info : UMIADatabaseFunctionLibrary::ReadRows<FMIAPictureBookInfo>(TEXT("PBCharaInfo"))) TabInfos[1].Items.Add(Info.ID);
    for (const auto& Info : UMIADatabaseFunctionLibrary::ReadRows<FMIAItemInfomation>(TEXT("ItemInfomation"))) {
        if (Info.bPictureBook) TabInfos[(Info.Kind == EItemKind::IK_Relic || Info.Kind2 == EItemKind::IK_Relic) ? 2 : 3].Items.Add(Info.ID);
    }
    for (int32 I = 0; I < TabInfos.Num(); ++I) {
        auto& Tab = TabInfos[I];
        Tab.ListCursor = NewObject<UListCursor>(Owner ? Owner : this);
        Tab.ListCursor->Initialize(Tab.Items.Num(), InPageSize, 0);
        Tab.ReleaseFlags.SetNumZeroed((Tab.Items.Num() + 7)/8);
        if (!Flags) continue;
        for (int32 J = 0; J < Tab.Items.Num(); ++J) {
            int32 Id = Tab.Items[J];
            if (I == 0 ? Flags->IsReleasedProtistInfo(Id) : I == 1 ? (Flags->CharaReleaseInfos.IsValidIndex(Id) && Flags->CharaReleaseInfos[Id]) : Flags->IsObtainedItem(Id))
                Tab.ReleaseFlags[J/8] |= 1 << (J & 7);
        }
    }
}

int32 UMIAPictureBookControl::GetTabIndex() const {
    return ActiveTab;
}

int32 UMIAPictureBookControl::GetShowHabitatFloor() const {
    return 3;
}

int32 UMIAPictureBookControl::GetShowHabitat() const {
    return 5;
}

TArray<int32> UMIAPictureBookControl::GetProtistHabitatFloor(const int32 ID) {
    return UMIADatabaseFunctionLibrary::GetMIAMonsterInfomation(ID).HabitatFloor;
}

TArray<int32> UMIAPictureBookControl::GetProtistHabitat(const int32 ID) {
    TArray<int32> Result;
    if (ID >= 2000) return Result;
    auto* Game = UMIAGameInstance::GetGameInstance();
    auto* Flags = Game ? Game->GetFlagManager() : nullptr;
    if (!Flags) return Result;
    const auto Collection = Flags->GetMonsterCollectInfo(ID);
    if (!(Collection.Infomation & 2u)) return Result;
    const auto Row = UMIADatabaseFunctionLibrary::GetMIAMonsterInfomation(ID);
    Result.Reserve(5);
    for (int32 I = 0; I < Row.Habitat.Num() && Result.Num() < 5; ++I) {
        if (uint32(Collection.Habitat) & (1u << (I & 31))) Result.Add(Row.Habitat[I]);
    }
    return Result;
}

FText UMIAPictureBookControl::GetProtistFeaturesText(const int32 ID) {
    return Features(ID, false);
}

int32 UMIAPictureBookControl::GetPageIndex() const {
    auto* Cursor = GetListCursor();
    return Cursor ? Cursor->GetPageIndex() : 0;
}

int32 UMIAPictureBookControl::GetListItemId(const int32 Index) const {
    const int32 Slot = Index == INDEX_NONE ? GetListIndex() : Index;
    return TabInfos.IsValidIndex(ActiveTab) && TabInfos[ActiveTab].Items.IsValidIndex(Slot) ? TabInfos[ActiveTab].Items[Slot] : 0;
}

int32 UMIAPictureBookControl::GetListIndex() const {
    auto* Cursor = GetListCursor();
    return Cursor ? Cursor->GetListIndex() : 0;
}

UListCursor* UMIAPictureBookControl::GetListCursor() const {
    return TabInfos.IsValidIndex(ActiveTab) ? TabInfos[ActiveTab].ListCursor : nullptr;
}

FText UMIAPictureBookControl::GetItemName(const int32 Index) const {
    const int32 Id = GetListItemId(Index);
    if (ActiveTab == 0) return Id > 1999 ? UMIADatabaseFunctionLibrary::GetMIAFishInfomation(Id).Name : UMIADatabaseFunctionLibrary::GetMIAMonsterInfomation(Id).Name;
    if (ActiveTab == 1) return UMIADatabaseFunctionLibrary::GetMIACharacterName(Id);
    return UMIADatabaseFunctionLibrary::GetItemName(Id);
}

FText UMIAPictureBookControl::GetCharaFeaturesText(const int32 ID) {
    return Features(ID, true);
}

int32 UMIAPictureBookControl::GetCategoryItemId(const uint8 Category, const int32 Index) const {
    const int32 Tab = Category == 255 ? ActiveTab : int32(Category);
    const int32 Slot = Index == INDEX_NONE ? GetListIndex() : Index;
    return TabInfos.IsValidIndex(Tab) && TabInfos[Tab].Items.IsValidIndex(Slot) ? TabInfos[Tab].Items[Slot] : 0;
}

bool UMIAPictureBookControl::StepOpen(int32 Delta, bool Looping) {
    auto* Cursor = GetListCursor();
    if (!Cursor) return false;
    const int32 N = Cursor->GetListSize();
    for (int32 I = 1; I < N; ++I) {
        int32 Slot = Cursor->GetListIndex() + Delta * I;
        if (!Looping && (Slot < 0 || Slot >= N)) break;
        Slot = (Slot + N) % N;
        if (IsReleasedList(Slot)) return Cursor->SetListIndex(Slot);
    }
    return false;
}
FText UMIAPictureBookControl::Features(int32 Id, bool bChara) const {
    const auto* Game = UMIAGameInstance::GetGameInstance();
    const auto* Flags = Game ? Game->GetFlagManager() : nullptr;
    if (!Flags) return FText::GetEmpty();
    int32 Limit = 0;
    if (bChara && Flags->CharaReleaseInfos.IsValidIndex(Id)) Limit = Flags->CharaReleaseInfos[Id];
    else if (!bChara && Flags->IsReleasedProtistInfo(Id)) Limit = 1;
    const auto Monster = UMIADatabaseFunctionLibrary::GetMIAMonsterInfomation(Id);
    if (!bChara && Monster.ID && Flags->MonsterCollectInfos.IsValidIndex(Monster.CollectIndex)) Limit = Flags->MonsterCollectInfos[Monster.CollectIndex].FeatureStep;
    TArray<FText> Parts;
    for (const auto& Row : UMIADatabaseFunctionLibrary::ReadRows<FMIAPictureBookInfo>(bChara ? TEXT("PBCharaInfo") : TEXT("PBProtistInfo"))) {
        if (Row.ID == Id) for (const auto& Detail : Row.Features) if (Detail.ReleaseVal <= Limit) Parts.Add(Detail.Infomation);
    }
    return UMIAMenuFunctionLibrary::AppendTexts(Parts, Parts.Num());
}
