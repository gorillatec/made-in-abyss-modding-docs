#include "MIAStatusFunctionLibrary.h"
#include "MIADatabaseFunctionLibrary.h"
#include "MIAPlayerBase.h"
#include "MIAGameInstance.h"
#include "MIACharacterStatus.h"
#include "Kismet/GameplayStatics.h"
#include "MIABackPackComponent.h"
#include "MIAFlagManagerSubsystem.h"

UMIAStatusFunctionLibrary::UMIAStatusFunctionLibrary() {
}

void UMIAStatusFunctionLibrary::SetPlayerSkillRank(const UObject* WorldContextObject, const ESkillKind Kind, const int32 Rank, const bool bIsAbyss) {
}

void UMIAStatusFunctionLibrary::SetAppearanceValue(FMIACharacterAppearance& Appearance, const EMakingItem Item, const int32 Value) {
    switch (Item) {
    case EMakingItem::MI_Face: Appearance.Face = Value & 255; break;
    case EMakingItem::MI_SkinColor: Appearance.SkinColor = Value & 255; break;
    case EMakingItem::MI_Hair: Appearance.Hair = Value & 255; break;
    case EMakingItem::MI_HairColor: Appearance.HairColor = Value & 255; break;
    case EMakingItem::MI_InnerColor: Appearance.Inner = Value & 255; break;
    case EMakingItem::MI_RoomWear: Appearance.Gender = static_cast<EGender>(Value & 255); break;
    case EMakingItem::MI_RightEyeColor: Appearance.RightEyeColor = Value & 255; break;
    case EMakingItem::MI_LeftEyeColor: Appearance.LeftEyeColor = Value & 255; break;
    default: break;
    }
}

int32 UMIAStatusFunctionLibrary::PlayerHasItemNum(const UObject* WorldContextObject, const int32 ID, const bool bIsAbyss, const bool bCheckItembox, const bool bCheckImportant) {
    const auto* Game = UMIAGameInstance::GetGameInstance();
    int32 Count = 0;
    if (bIsAbyss) {
        auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerPawn(WorldContextObject, 0));
        if (Player) Count = Player->GetHasItemIdNum(ID);
    } else if (Game) {
        for (const auto& Item : Game->BackPackContents.Items) {
            if (Item.ID == ID) Count += FMath::Max(0, Item.Num - (Item.EquipWork ? 1 : 0));
        }
    }
    if (Game && bCheckItembox) Count += Game->Itembox.Units(ID);
    if (Game && bCheckImportant) Count += Game->ImportantBag.Units(ID);
    return Count;
}

bool UMIAStatusFunctionLibrary::PlayerHasItemKind(const UObject* WorldContextObject, const EItemKind InKind, const bool bIsAbyss, const bool bCheckItembox, const bool bCheckImportant) {
    return ExpandPlayerHasItemKind(WorldContextObject, InKind, INDEX_NONE, bIsAbyss, bCheckItembox, bCheckImportant);
}

bool UMIAStatusFunctionLibrary::PlayerHasItem(const UObject* WorldContextObject, const int32 ID, const bool bIsAbyss, const bool bCheckItembox, const bool bCheckImportant) {
    const auto* Game = UMIAGameInstance::GetGameInstance();
    if (!bIsAbyss) return Game && Game->HasItem(ID, true, bCheckItembox, bCheckImportant);
    auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerPawn(WorldContextObject, 0));
    if (Player && Player->HasItemId(ID, false, true, bCheckImportant)) return true;
    return bCheckItembox && Game && Game->Itembox.Units(ID) > 0;
}

bool UMIAStatusFunctionLibrary::PlayerDecItem(const UObject* WorldContextObject, const int32 ID, const int32 Num, const bool bIsAbyss) {
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (UMIADatabaseFunctionLibrary::IsImportantItem(ID)) {
        if (Game) Game->ImportantBag.Take(ID, Num);
    } else if (bIsAbyss) {
        auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerPawn(WorldContextObject, 0));
        if (!Player) return false;
        Player->DecItemById(ID, Num);
    } else {
        if (!Game) return false;
        Game->BackPackContents.Take(ID, Num);
        if (!PlayerHasItemNum(WorldContextObject, ID, false, false, false)) {
            for (int32& Slot : Game->PlayerAttribute.EquipItem.AttachItemIds) if (Slot == ID) Slot = 0;
        }
    }
    if (Game) Game->UpdateQuestMark();
    return true;
}

EStorageSite UMIAStatusFunctionLibrary::PlayerAddItem(const UObject* WorldContextObject, const int32 ID, const int32 Num, const bool bIsAbyss) {
    auto* Game = UMIAGameInstance::GetGameInstance();
    auto* Flags = Game ? Game->GetSubsystem<UMIAFlagManagerSubsystem>() : nullptr;
    EStorageSite Destination = EStorageSite::SS_None;
    if (UMIADatabaseFunctionLibrary::IsImportantItem(ID)) {
        if (Game) Game->ImportantBag.Put(UMIADatabaseFunctionLibrary::MakeMIAItem(ID, Num, -1));
        Destination = EStorageSite::SS_Important;
    } else {
        const auto Item = UMIADatabaseFunctionLibrary::MakeMIAItem(ID, Num, -1);
        if (bIsAbyss) {
            auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerPawn(WorldContextObject, 0));
            if (!Player) return Destination;
            if (auto* Bag = Player->GetBackPackComponent()) {
                if (Bag->BackPack.Put(Item)) Destination = EStorageSite::SS_Backpack;
                Bag->UpdateBackpackWeight_Implementation();
            }
            if (Player->StatusManager) Player->StatusManager->UpdateSelectItemInfoWhenAdding(ID);
        } else if (Game) {
            if (Game->BackPackContents.Put(Item)) Destination = EStorageSite::SS_Backpack;
            else if (Game->Itembox.Put(Item)) Destination = EStorageSite::SS_ItemBox;
        }
    }
    if (Destination != EStorageSite::SS_None) {
        if (Flags) Flags->ObtainItemFlagOn(ID);
        if (Game) Game->UpdateQuestMark();
    }
    return Destination;
}

bool UMIAStatusFunctionLibrary::NotEqual_EquipCostume(const FMIAEquipCostume& A, const FMIAEquipCostume& B) {
    if (A.EquipmentParts != B.EquipmentParts || A.Accessories.Num() != B.Accessories.Num()) return true;
    for (int32 I = 0; I < A.Accessories.Num(); ++I) {
        const auto& Left = A.Accessories[I];
        const auto& Right = B.Accessories[I];
        if (Left.Part != Right.Part || Left.ID != Right.ID || Left.Index != Right.Index) return true;
    }
    return false;
}

bool UMIAStatusFunctionLibrary::NotEqual_CharacterAppearance(const FMIACharacterAppearance& A, const FMIACharacterAppearance& B) {
    return A.Gender != B.Gender || A.Hair != B.Hair || A.Face != B.Face ||
           A.HairColor != B.HairColor || A.SkinColor != B.SkinColor ||
           A.RightEyeColor != B.RightEyeColor || A.LeftEyeColor != B.LeftEyeColor ||
           A.Inner != B.Inner;
}

FMIAItemRingMenuInfo UMIAStatusFunctionLibrary::GetRingMenuInfo(const UObject* WorldContextObject, const bool bAbyss) {
    auto* Player = bAbyss ? Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(WorldContextObject,0)) : nullptr;
    if (Player && Player->StatusManager) return Player->StatusManager->GetItemRingMenuInfo();
    FMIAItemRingMenuInfo Out;
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (Game) for (auto Id : Game->PlayerAttribute.EquipItem.AttachItemIds) {
        FMIARingItemInfo Entry;
        Entry.ID = Id;
        Entry.Num = Game->BackPackContents.Units(Id);
        Entry.bCanUse = Entry.Num > 0 && UMIADatabaseFunctionLibrary::CanUseItem(Id);
        Out.RingItems.Add(Entry);
    }
    return Out;
}

float UMIAStatusFunctionLibrary::GetPlayerStatusValue(const UObject* WorldContextObject, const ECharaStatusKind Kind, const bool BMax, const bool bAbyss) {
    if (!bAbyss) {
        if (Kind != ECharaStatusKind::CSK_Life) return 100.f;
        const auto* Game = UMIAGameInstance::GetGameInstance();
        if (!Game) return 0.f;
        const auto& Data = Game->PlayerAttribute;
        float Bonus = 0.f;
        for (const auto& Equipped : Data.EquipCostume.Accessories) {
            const auto Row = UMIADatabaseFunctionLibrary::GetMIAAccessoryEffect(Equipped.ID);
            if (Row.Effect == EAccEffectKind::AEK_Life) Bonus += Row.Value;
            if (Row.Effect2 == EAccEffectKind::AEK_Life) Bonus += Row.Value2;
        }
        return UMIADatabaseFunctionLibrary::GetLvParameter(Data.ExplorerManager.Level).Life + Bonus;
    }
    auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerPawn(WorldContextObject, 0));
    const auto* Stats = Player ? Player->StatusManager : nullptr;
    if (!Stats) return 0.f;
    if (Kind == ECharaStatusKind::CSK_Life) return BMax ? Stats->GetMaxLife() : Stats->Life;
    return BMax ? 100.f : Stats->GetSubGaugeValue(Kind);
}

void UMIAStatusFunctionLibrary::GetPlayerStatusInfo(const UObject* WorldContextObject, const ECharaStatusKind Kind, const bool bAbyss, float& Value, float& Max, float& Rate) {
    const auto* Player = bAbyss ? Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(WorldContextObject,0)) : nullptr;
    auto* Status = Player ? Player->StatusManager : nullptr;
    auto* Game = UMIAGameInstance::GetGameInstance();
    Max = 100.f;
    if (Kind == ECharaStatusKind::CSK_Life) Max = Status ? Status->GetMaxLife() : Game ? UMIADatabaseFunctionLibrary::GetLvParameter(Game->PlayerAttribute.ExplorerManager.Level).Life : 0.f;
    Value = Status ? (Kind == ECharaStatusKind::CSK_Life ? Status->Life : Status->GetSubGaugeValue(Kind)) : Max;
    Rate = Max > 0.f ? Value / Max : 0.f;
}

int32 UMIAStatusFunctionLibrary::GetPlayerSkillRank(const UObject* WorldContextObject, const ESkillKind Kind, const bool bIsAbyss) {
    return 0;
}

void UMIAStatusFunctionLibrary::GetPlayerParamaterInfo(const UObject* WorldContextObject, const bool bAbyss, int32& Atk, int32& AtkCorr, int32& Def, int32& DefCorr) {
    auto* Player = bAbyss ? Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(WorldContextObject,0)) : nullptr;
    auto* Game = UMIAGameInstance::GetGameInstance();
    auto* Data = Player && Player->StatusManager ? &Player->StatusManager->Attribute : Game ? &Game->PlayerAttribute : nullptr;
    Atk = AtkCorr = Def = DefCorr = 0;
    if (!Data) return;
    const auto Base = UMIADatabaseFunctionLibrary::GetLvParameter(Data->ExplorerManager.Level);
    Atk = FMath::TruncToInt(Base.Offensive);
    Def = FMath::TruncToInt(Base.Defensive);
    for (int32 Id : Data->EquipCostume.EquipmentParts) if (Id) {
        const auto Item = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Id);
        AtkCorr += FMath::TruncToInt(Item.Offensive);
        DefCorr += FMath::TruncToInt(Item.Defensive);
    }
}

void UMIAStatusFunctionLibrary::GetPlayerExplorerInfo(const UObject* WorldContextObject, const bool bAbyss, EWhistleRank& Whistle, int32& Lv, int32& Exp, int32& NeedExp) {
    auto* Player = bAbyss ? Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(WorldContextObject, 0)) : nullptr;
    const auto* Game = UMIAGameInstance::GetGameInstance();
    const auto* Data = Player && Player->StatusManager ? &Player->StatusManager->Attribute : Game ? &Game->PlayerAttribute : nullptr;
    Whistle = Data ? Data->Whistle : EWhistleRank(0);
    Lv = Data ? Data->ExplorerManager.Level : 0;
    Exp = Data ? Data->ExplorerManager.Experiences : 0;
    NeedExp = UMIADatabaseFunctionLibrary::GetNextLvNeedExp(Lv);
}

int32 UMIAStatusFunctionLibrary::GetMaximumMoney() {
    return 9999999;
}

int32 UMIAStatusFunctionLibrary::GetMaximumLevel() {
    return 99;
}

int32 UMIAStatusFunctionLibrary::GetFuncOffBit(const TArray<int32> HelpIds, const int32 LimitBit) {
    if (!(LimitBit & 1)) return 0;
    uint32 Mask = 0;
    for (int32 Index = 0; Index < HelpIds.Num(); ++Index) {
        const int32 Id = HelpIds[Index];
        if (Id == 6 || Id == 14 || Id == 31) Mask |= 1u << (Index & 31);
    }
    return static_cast<int32>(Mask);
}

FMIAEquipCostume UMIAStatusFunctionLibrary::GetEquipCostumeFromAttribute(const FMIACharacterAttribute InAttribute) {
    return InAttribute.EquipCostume;
}

int32 UMIAStatusFunctionLibrary::GetAppearanceValue(const EMakingItem Item, const FMIACharacterAppearance& Appearance) {
    switch (Item) {
    case EMakingItem::MI_Face: return Appearance.Face;
    case EMakingItem::MI_SkinColor: return Appearance.SkinColor;
    case EMakingItem::MI_Hair: return Appearance.Hair;
    case EMakingItem::MI_HairColor: return Appearance.HairColor;
    case EMakingItem::MI_InnerColor: return Appearance.Inner;
    case EMakingItem::MI_RoomWear: return static_cast<int32>(Appearance.Gender);
    case EMakingItem::MI_RightEyeColor: return Appearance.RightEyeColor;
    case EMakingItem::MI_LeftEyeColor: return Appearance.LeftEyeColor;
    default: return 0;
    }
}

int32 UMIAStatusFunctionLibrary::GetAppearanceEyeId2Cursor(const int32 Index) {
    return Index + (Index > 4 ? 2 : 1);
}

int32 UMIAStatusFunctionLibrary::GetAppearanceEyeCursor2Id(const int32 Value) {
    return Value - (Value > 5 ? 2 : 1);
}

bool UMIAStatusFunctionLibrary::ExpandPlayerHasItemKind(const UObject* WorldContextObject, const EItemKind InKind, const int32 InWork, const bool bIsAbyss, const bool bCheckItembox, const bool bCheckImportant) {
    const auto* Game = UMIAGameInstance::GetGameInstance();
    if (bIsAbyss) {
        auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerPawn(WorldContextObject, 0));
        if (Player && Player->ExpandHasItemKind(InKind, InWork, false, true)) return true;
    }
    return Game && Game->ExpandHasItemKind(InKind, InWork, !bIsAbyss, bCheckItembox, bCheckImportant);
}

bool UMIAStatusFunctionLibrary::EqualEqual_EquipCostume(const FMIAEquipCostume& A, const FMIAEquipCostume& B) {
    return !NotEqual_EquipCostume(A, B);
}

bool UMIAStatusFunctionLibrary::EqualEqual_CharacterAppearance(const FMIACharacterAppearance& A, const FMIACharacterAppearance& B) {
    return !NotEqual_CharacterAppearance(A, B);
}

void UMIAStatusFunctionLibrary::ConvMakingItemInfo(const EMakingItem Item, const int32 Cursor, EMakingItem& Kind, int32& Index) {
    Kind = Item;
    Index = Cursor;
    if (Item == EMakingItem::MI_EyeColor) {
        Kind = Cursor > 7 ? EMakingItem::MI_LeftEyeColor : EMakingItem::MI_RightEyeColor;
        if (Cursor != INDEX_NONE) Index = Cursor % 8;
    }
}

float UMIAStatusFunctionLibrary::ConvDisplayValueOfGauge(const float Value) {
    if (!(Value > 0.f)) return 0.f;
    if (Value < 1.f) return 1.f;
    return Value >= 2147483648.f ? Value : FMath::FloorToFloat(Value);
}

float UMIAStatusFunctionLibrary::CalcHealthRate(const float Health, const float MaxHealth) {
    if (!(Health > 0.f) || !(MaxHealth > 0.f)) return 0.f;
    return FMath::Max(1.f, Health) / MaxHealth;
}

void UMIAStatusFunctionLibrary::CalcExplorerLv(const int32 OrgLv, const int32 OrgExp, const int32 AddExp, int32& ResultLv, int32& ResultExp) {
    ResultLv = OrgLv;
    ResultExp = OrgExp;
    if (OrgLv >= 99) return;
    ResultExp += AddExp;
    while (ResultLv < 99) {
        const int32 Cost = UMIADatabaseFunctionLibrary::GetNextLvNeedExp(ResultLv);
        if (Cost <= 0 || Cost > ResultExp) return;
        ++ResultLv;
        ResultExp -= Cost;
    }
    ResultExp = 0;
}

void UMIAStatusFunctionLibrary::AdjustmentName(const FString& inString, bool& bCanSet, FString& OutString) {
    OutString = inString.TrimStartAndEnd();
    OutString.ReplaceInline(TEXT("\r"), TEXT(""));
    OutString.ReplaceInline(TEXT("\n"), TEXT(""));
    bCanSet = !OutString.IsEmpty();
}


