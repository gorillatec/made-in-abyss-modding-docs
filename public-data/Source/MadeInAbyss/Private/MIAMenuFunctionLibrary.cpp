#include "MIAMenuFunctionLibrary.h"
#include "MIADatabaseFunctionLibrary.h"
#include "MIAStatusFunctionLibrary.h"
#include "MIAGameInstance.h"
#include "MIAPlayerBase.h"
#include "MIAAISupporterBase.h"
#include "MIABackPackComponent.h"
#include "MIABagBase.h"
#include "MIAQuestInfo.h"
#include "MIASupporterInfo.h"
#include "MIAMapInfomation.h"
#include "Kismet/GameplayStatics.h"

UMIAMenuFunctionLibrary::UMIAMenuFunctionLibrary() {
}

void UMIAMenuFunctionLibrary::ItemRingListShowControl(const int32 ItemId, const FMIAItemRingMenuInfo& MenuInfo, bool& bIsList, EItemKind& itemKind, TArray<FMIAItem>& ListItems) {
    const auto Item = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(ItemId);
    auto Has = [&](EItemKind K){ return Item.Kind == K || Item.Kind2 == K; };
    itemKind = EItemKind::IK_Not;
    ListItems.Reset();
    if (Has(EItemKind::IK_Gun)) { itemKind = EItemKind::IK_Bullet; ListItems = MenuInfo.Bullets; }
    else if (Has(EItemKind::IK_Bow)) { itemKind = EItemKind::IK_Arrow; ListItems = MenuInfo.Arrows; }
    else if (Has(EItemKind::IK_FishingRod)) { itemKind = EItemKind::IK_FishingBait; ListItems = MenuInfo.Baits; }
    bIsList = itemKind != EItemKind::IK_Not;
}

void UMIAMenuFunctionLibrary::InitSynthesizeInfo(FMIASyntheticInfo& Info) {
    Info = FMIASyntheticInfo{};
}

void UMIAMenuFunctionLibrary::InitEvacuateInfo(FMIAEvacuateItemList& Info) {
    Info = FMIAEvacuateItemList{};
}

EMenuItemTabKind UMIAMenuFunctionLibrary::GetTabKindFromStorageSite(const EStorageSite Site) {
    switch (static_cast<uint8>(Site)) {
    case 0: return static_cast<EMenuItemTabKind>(0);
    case 3: return static_cast<EMenuItemTabKind>(2);
    case 4: return static_cast<EMenuItemTabKind>(3);
    default: return static_cast<EMenuItemTabKind>(4);
    }
}

void UMIAMenuFunctionLibrary::GetSupporterParameter(const int32 ID, const AActor* Actor, float& MaxHealth, float& Health, float& Rate, int32& Offensive, int32& AddOffensive, int32& Defensive, int32& AddDefensive) {
    MaxHealth = Health = Rate = 1.f;
    Offensive = AddOffensive = Defensive = AddDefensive = 0;
    if (!ID) return;
    const auto Row = UMIADatabaseFunctionLibrary::GetMIASupporterInfo(ID);
    if (const auto* Supporter = Cast<AMIAAISupporterBase>(Actor)) {
        MaxHealth = Supporter->GetMaxHealth();
        Health = Supporter->GetHealth();
        Rate = Health > 0.f && MaxHealth > 0.f ? FMath::Max(1.f, Health) / MaxHealth : 0.f;
        Offensive = FMath::TruncToInt(Supporter->Parameter.Offensive);
        Defensive = FMath::TruncToInt(Supporter->Parameter.Defensive);
    } else if (Row.ID) {
        const auto Stats = UMIADatabaseFunctionLibrary::GetSupporterLvParameter(ID, Row.ExplorerLevel);
        MaxHealth = Health = Stats.Life;
        Offensive = FMath::TruncToInt(Stats.Offensive);
        Defensive = FMath::TruncToInt(Stats.Defensive);
    }
    if (Row.ID) AddOffensive = FMath::TruncToInt(UMIADatabaseFunctionLibrary::GetWeaponOffensive(
        Row.WeaponInfo.ID, Row.WeaponInfo.Bullet));
}

void UMIAMenuFunctionLibrary::GetSupporterInfomation(const int32 ID, const AActor* Actor, FText& Name, int32& CharaID, EWhistleRank& Whistle, int32& skillId, int32& Level, int32& Exp, int32& NextExp) {
    const auto Row = UMIADatabaseFunctionLibrary::GetMIASupporterInfo(ID);
    CharaID = Row.CharaID;
    Name = UMIADatabaseFunctionLibrary::GetMIACharacterName(CharaID);
    Whistle = Row.Whistle;
    Level = Row.ExplorerLevel;
    Exp = 0;
    skillId = INDEX_NONE;
    NextExp = UMIADatabaseFunctionLibrary::GetNextLvNeedExp(Level);
}

EStorageSite UMIAMenuFunctionLibrary::GetStorageSiteFromTabKind(const EMenuItemTabKind Kind) {
    switch (static_cast<uint8>(Kind)) {
    case 0: return static_cast<EStorageSite>(0);
    case 2: return static_cast<EStorageSite>(3);
    case 3: return static_cast<EStorageSite>(4);
    default: return static_cast<EStorageSite>(6);
    }
}

int32 UMIAMenuFunctionLibrary::GetSkillIconId(const ESkillSubCategory SubCate) {
    switch (static_cast<uint8>(SubCate)) {
    case 1: return static_cast<int32>(11);
    case 2: return static_cast<int32>(12);
    case 3: return static_cast<int32>(2);
    case 4: return static_cast<int32>(3);
    case 5: return static_cast<int32>(15);
    case 6: return static_cast<int32>(5);
    case 7: return static_cast<int32>(6);
    case 8: return static_cast<int32>(7);
    case 9: return static_cast<int32>(8);
    case 10: return static_cast<int32>(9);
    case 11: return static_cast<int32>(10);
    case 13: return static_cast<int32>(1);
    case 14: return static_cast<int32>(4);
    case 15: return static_cast<int32>(14);
    case 16: return static_cast<int32>(13);
    default: return static_cast<int32>(0);
    }
}

float UMIAMenuFunctionLibrary::GetRingMenuMouseDeadZone() {
    return 0.5f;
}

int32 UMIAMenuFunctionLibrary::GetRefineKindNum() {
    return 24;
}

TArray<EItemRefineKind> UMIAMenuFunctionLibrary::GetRefineKindList(const TArray<uint8>& Bits) {
    TArray<EItemRefineKind> Found;
    for (int32 I = 0; I < Bits.Num() * 8; ++I) if (Bits[I/8] & (1 << (I & 7))) Found.Add(EItemRefineKind(I));
    return Found;
}

TArray<FText> UMIAMenuFunctionLibrary::GetProtistHabitatText(const TArray<int32>& Habitat, const int32 ShowNum, const int32 LineMax) {
    TArray<FText> Result;
    Result.Reserve(4);
    const int32 Count = FMath::Min(ShowNum, Habitat.Num());
    const auto* Game = UMIAGameInstance::GetGameInstance();
    const FString Separator = Game && Game->Option.DisplayLanguage == 0 ? TEXT(". ") : TEXT(" ");
    TArray<FString> Line;
    for (int32 Index = 0; Index < Count; ++Index) {
        const auto Row = UMIADatabaseFunctionLibrary::GetMIAMapInfomation(Habitat[Index], 0);
        if (LineMax != INDEX_NONE && Line.Num() >= LineMax) {
            Result.Add(FText::FromString(FString::Join(Line, *Separator) + Separator));
            Line.Reset();
        }
        if (Row.ID) Line.Add(Row.Name.ToString());
    }
    if (Line.Num()) Result.Add(FText::FromString(FString::Join(Line, *Separator)));
    return Result;
}

FMIABacklog UMIAMenuFunctionLibrary::GetLogMessage(const int32 ID, const int32 Work) {
    const auto Row = UMIADatabaseFunctionLibrary::GetEventMessage(ID);
    FMIABacklog Log;
    Log.VoiceId = Row.Voice;
    Log.Message = Row.Message;
    Log.Name = Row.Talker;
    return Log;
}

EItemDetailCategory UMIAMenuFunctionLibrary::GetItemDetailCategory(const int32 ID) {
    const auto Item = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(ID);
    for (auto Kind : {Item.Kind, Item.Kind2}) {
        if (Kind >= EItemKind::IK_Pickel && Kind <= EItemKind::IK_FireCannon) return EItemDetailCategory::IDC_Weapon;
        if (Kind >= EItemKind::IK_Hat && Kind <= EItemKind::IK_Shoes) return EItemDetailCategory::IDC_Costume;
        if (Kind == EItemKind::IK_Cuisine) return EItemDetailCategory::IDC_Cuisine;
    }
    return EItemDetailCategory::IDC_Other;
}

void UMIAMenuFunctionLibrary::GetCustomInfoFromSelect(const ESelectItemKind Kind, const int32 Index, EItemRefineKind& RefKind, EItemSortKind& SortKind, EItemSortOrder& Order) {
    RefKind = EItemRefineKind::IRK_None;
    SortKind = EItemSortKind::ISK_Possession;
    Order = EItemSortOrder::ISO_Ascending;
    if (Kind == ESelectItemKind::SIK_Costume && Index >= 0 && Index < 5) RefKind = EItemRefineKind(Index + 7);
    else if (Kind == ESelectItemKind::SIK_Accessory) RefKind = EItemRefineKind::IRK_Accessory;
}

float UMIAMenuFunctionLibrary::GetCompareParam(const int32 OrgId, const int32 TrgId) {
    const auto From = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(OrgId);
    const auto To = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(TrgId);
    const auto Category = GetItemDetailCategory(OrgId);
    if (Category != GetItemDetailCategory(TrgId)) return 0.f;
    if (Category == EItemDetailCategory::IDC_Costume) return To.Defensive - From.Defensive;
    if (Category == EItemDetailCategory::IDC_Weapon) return To.Offensive - From.Offensive;
    return 0.f;
}

ESkillKind UMIAMenuFunctionLibrary::ConvSkillKindFromCharacteristicIconId(const int32 ID) {
    return static_cast<ESkillKind>(ID == 0 ? 0 : ID + (ID < 16 ? 9 : 14));
}

FMIAItem UMIAMenuFunctionLibrary::ConvertMoveItem(const FMIAMenuItemInfo& MenuItem, const int32 Num) {
    auto Out = Conv_MIAItemToMIAMenuItemInfo(MenuItem);
    if (Num >= 0) Out.Num = Num;
    return Out;
}

FMIAItem UMIAMenuFunctionLibrary::Conv_MIAItemToMIAMenuItemInfo(const FMIAMenuItemInfo& MenuItem) {
    FMIAItem Item;
    Item.ID = MenuItem.ID;
    Item.Num = MenuItem.Num;
    Item.Work = MenuItem.Work;
    return Item;
}

bool UMIAMenuFunctionLibrary::CanClearQuest(const UObject* WorldContextObject, const int32 ID, const bool bAbyss) {
    const auto Quest = UMIADatabaseFunctionLibrary::GetMIAQuestInfo(ID);
    if (!Quest.ID || Quest.Category != EQuestCategory::QC_Collection) return false;
    const auto* Game = UMIAGameInstance::GetGameInstance();
    const FMIABagBase* Bag = nullptr;
    if (bAbyss) {
        auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerPawn(WorldContextObject, 0));
        const auto* Pack = Player ? Player->GetBackPackComponent() : nullptr;
        if (Pack) Bag = &Pack->BackPack;
    } else if (Game) {
        Bag = &Game->BackPackContents;
    }
    for (const auto& Target : Quest.TargetItems) {
        if (!Target.ID) continue;
        int32 Have = 0;
        if (UMIADatabaseFunctionLibrary::IsImportantItem(Target.ID)) {
            if (Game) Have = Game->ImportantBag.Units(Target.ID);
        } else if (Bag) {
            for (const auto& Item : Bag->Items) {
                if (Item.ID == Target.ID) Have += Item.Num - (Item.EquipWork != 0 ? 1 : 0);
            }
        }
        if (Target.Num > Have) return false;
    }
    return true;
}

int32 UMIAMenuFunctionLibrary::CalcRingFocusIndexForMouse(const float Deg, const TArray<float>& Angles) {
    for (int32 I = 0; I < 16 && I + 1 < Angles.Num(); I += 2) {
        float From = Angles[I], To = Angles[I+1];
        if (From <= To ? (From <= Deg && Deg < To) : (From <= Deg || Deg < To)) return I / 2;
    }
    return -2;
}

int32 UMIAMenuFunctionLibrary::CalcRingFocusIndex(const float Deg, const TArray<float>& Angles) {
    for (int32 I = 0; I < Angles.Num(); ++I) {
        float From = Angles[I == 0 ? Angles.Num()-1 : I-1], To = Angles[I];
        if (From <= To ? (From <= Deg && Deg < To) : (From <= Deg || Deg < To)) return I;
    }
    return 0;
}

FVector2D UMIAMenuFunctionLibrary::CalcMouseAmount(const FVector2D Amount) {
    FVector2D Value = Amount.GetSafeNormal();
    if (FMath::Abs(Value.X) < .2f) Value.X = 0.f;
    if (FMath::Abs(Value.Y) < .2f) Value.Y = 0.f;
    return Value;
}

FText UMIAMenuFunctionLibrary::AppendTexts(const TArray<FText>& InTexts, const int32 ShowMax) {
    FString Joined;
    for (int32 I = 0; I < InTexts.Num() && (ShowMax <= 0 || I < ShowMax); ++I) Joined += InTexts[I].ToString();
    return FText::FromString(Joined);
}


