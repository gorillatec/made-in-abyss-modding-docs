#include "MIAMenuItemListInfomation.h"
#include "MIACharacterStatus.h"
#include "MIAGameInstance.h"
#include "MIADatabaseFunctionLibrary.h"
#include "MIABackPackComponent.h"
#include "MIAFlagManagerSubsystem.h"
#include "MIAStatusFunctionLibrary.h"
#include "BoxCursor.h"
#include "ListCursor.h"
#include "MIAItemBox.h"
#include "MIASyntheticItemInfo.h"
#include "MIAPlayerBase.h"
#include "Kismet/GameplayStatics.h"
#include "MIABagInterface.h"
#include "MIAItemInfomation.h"

namespace MIAInventory {
int32 CraftLimit(const FMIASyntheticInfo& Info) {
    int32 Limit = 0;
    for (const auto& Need : Info.Materials) {
        if (Need.Num < 1 || Need.Work < Need.Num) return 0;
        const int32 N = Need.Work / Need.Num;
        Limit = Limit ? FMath::Min(N, Limit) : N;
    }
    return Limit;
}
}

UMIAMenuItemListInfomation::UMIAMenuItemListInfomation() {
    this->bIsAbys = false;
    this->bCtlBox = false;
    this->bSafeHouse = false;
    this->WorkValue = 0;
    this->RefineBits.AddDefaulted(6);
    this->RefineKind = EItemRefineKind::IRK_None;
    this->SortKind = EItemSortKind::ISK_WeaponKind;
    this->SortOrder = EItemSortOrder::ISO_Ascending;
    this->SubRefine = EItemRefineKind::IRK_None;
    this->SyntheticCategories.AddDefaulted(5);
}

bool UMIAMenuItemListInfomation::UpdateSettingItem(const EMenuItemTabKind Kind, const int32 ID) {
    if (Kind != EMenuItemTabKind::MITK_Rucksack || !Status.IsValid()) return false;
    Status->UpdateAllSettingItemList();
    return GetStorageNum(ID) > 0;
}

void UMIAMenuItemListInfomation::UpdateCursor(FMIAMenuItemTabInfo& Tab, const FMIAMenuItemInfo& WorkItem) {
    if (!Tab.Curosor) return;
    const int32 Match = Tab.Items.IndexOfByPredicate([&](const FMIAMenuItemInfo& Entry){return Entry.ID == WorkItem.ID && Entry.Work == WorkItem.Work;});
    Tab.Curosor->SetListIndex(Match == INDEX_NONE ? FMath::Min(Tab.Curosor->GetListIndex(), Tab.Items.Num() - 1) : Match);
}

bool UMIAMenuItemListInfomation::UpdateCarrySlot(const int32 Slot, const int32 OldSlot) {
    return bIsAbys && Status.IsValid() && Status->UpdateCarrySlot(Slot, OldSlot);
}

void UMIAMenuItemListInfomation::ThrowAwayCarryItem(const int32 Index, const int32 Num) {
    const int32 Id = GetEquipItemId(Index);
    auto* Pack = BagFor(EMenuItemTabKind::MITK_Rucksack);
    if (!Pack || !Id || Num < 1 || Num > Pack->Units(Id)) return;
    Pack->Take(Id, Num);
    if (!Pack->Units(Id)) RemoveCarryItem(Index);
}

void UMIAMenuItemListInfomation::SynthesizeItem(const FMIASyntheticInfo& Info, const int32 Num) {
    if (Num <= 0 || Num > 99 || !Info.ResultItemId) return;
    const auto Recipe = MakeSyntheticInfo(Info.ResultItemId);
    if (MIAInventory::CraftLimit(Recipe) < Num || GetSyntheticError(Info.ResultItemId)) return;
    const auto Limit = GetLimitWeight(EMenuItemTabKind::MITK_Rucksack);
    if (Limit > 0 && GetSynthesizeBackpackWeight(Recipe, Num) > Limit) return;
    auto* Pack = BagFor(EMenuItemTabKind::MITK_Rucksack);
    auto* Box = bCtlBox ? BagFor(EMenuItemTabKind::MITK_ItemBox) : nullptr;
    if (!Pack) return;
    FMIABagBase NewPack = *Pack, NewBox;
    if (Box) NewBox = *Box;
    for (const auto& Need : Recipe.Materials) {
        int32 Left = Need.Num * Num;
        Left -= NewPack.Take(Need.ID, Left);
        if (Left > 0 && NewBox.Take(Need.ID, Left) != Left) return;
    }
    if (!NewPack.Put(UMIADatabaseFunctionLibrary::MakeMIAItem(Info.ResultItemId, Num, -1))) return;
    Pack->Items = MoveTemp(NewPack.Items);
    if (Box) Box->Items = MoveTemp(NewBox.Items);
}

void UMIAMenuItemListInfomation::SetWorkValue(const int32 Value) {
    WorkValue = Value;
}

bool UMIAMenuItemListInfomation::SetRelicExp(const int32 Exp) {
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Game || Game->bIsHelloMode) return false;
    auto& Attr = Game->PlayerAttribute;
    auto& Explorer = Attr.ExplorerManager;
    const int32 Before = Explorer.Level;
    UMIAStatusFunctionLibrary::CalcExplorerLv(Before, Explorer.Experiences, Exp, Explorer.Level, Explorer.Experiences);
    Attr.SkillManager.ExplorerLv = Explorer.Level;
    return Explorer.Level != Before;
}

bool UMIAMenuItemListInfomation::SellItem(const EMenuItemTabKind eKind, const int32 Index, const int32 Num) {
    auto* Game = UMIAGameInstance::GetGameInstance();
    const auto Item = GetItem(eKind, Index);
    if (!Game || Num < 1 || Num > Item.Num || UMIADatabaseFunctionLibrary::IsImportantItem(Item.ID)) return false;
    const int64 Gain = int64(Num) * UMIADatabaseFunctionLibrary::GetTradePrice(Item.ID, true);
    if (Gain < 0 || Gain > MAX_int32 - int64(Game->Money) || !DeleteItem(eKind, Index, Num)) return false;
    Game->Money += int32(Gain);
    return true;
}

void UMIAMenuItemListInfomation::ResetWorkValue() {
    WorkValue = 0;
}

void UMIAMenuItemListInfomation::RemoveCarryItem(const int32 Index) {
    auto* Attr = EditableAttribute();
    if (!Attr || !Attr->EquipItem.AttachItemIds.IsValidIndex(Index)) return;
    Attr->EquipItem.AttachItemIds[Index] = 0;
    UpdateCarrySlot(Index, INDEX_NONE);
}

void UMIAMenuItemListInfomation::RemoveAccessory(const ECostumePart Part, const int32 Index) {
    auto* Attr = EditableAttribute();
    if (Attr) Attr->EquipCostume.Accessories.RemoveAll([&](const FMIAAccessoryEquipInfo& A){ return A.Part == Part && A.Index == Index; });
}

void UMIAMenuItemListInfomation::ReflectOrthParamater() {
    const auto* Attr = GetMenuAttribute();
    if (Attr && Status.IsValid()) Status->UpdateOrthParamater(*Attr);
}

void UMIAMenuItemListInfomation::NewSynthesizeCategoryOff(const ESyntheticCategory Category) {
    auto* Game = UMIAGameInstance::GetGameInstance();
    auto* Flags = Game ? Game->GetFlagManager() : nullptr;
    if (!Flags) return;
    for (const auto& Row : UMIADatabaseFunctionLibrary::ReadRows<FMIASyntheticItemInfo>(TEXT("SyntheticItem"))) {
        const int32 Bit = Row.Index;
        if (Row.Category == Category && Bit >= 0 && Flags->SyntheticItemNewFlags.IsValidIndex(Bit/8)) Flags->SyntheticItemNewFlags[Bit/8] &= ~(1 << (Bit & 7));
    }
}

void UMIAMenuItemListInfomation::MoveCarryItem(const int32 Index, const int32 Num) {
    const int32 Id = GetEquipItemId(Index);
    if (!Id || Num <= 0) return;
    auto* Pack = BagFor(EMenuItemTabKind::MITK_Rucksack);
    auto* Box = BagFor(EMenuItemTabKind::MITK_ItemBox);
    if (!Pack || !Box || Pack->Units(Id) < Num) return;
    const auto Moved = UMIADatabaseFunctionLibrary::MakeMIAItem(Id, Num, INDEX_NONE);
    if (!UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Id).ID) return;
    Pack->Take(Id, Num);
    RefreshMenuWeight();
    if (bIsAbys) {
        if (auto* CurrentStatus = Status.Get()) CurrentStatus->UpdateSelectItemInfo(Id, true);
    } else {
        int32 Available = 0;
        for (const auto& Slot : Pack->Items) if (Slot.ID == Id) Available += Slot.Num - (Slot.EquipWork ? 1 : 0);
        if (Available <= 0) {
            if (auto* Attr = EditableAttribute()) {
                for (int32& Slot : Attr->EquipItem.AttachItemIds) if (Slot == Id) Slot = 0;
            }
        }
    }
    AddMenuStacks(*Box, Moved, false);
}

FMIASyntheticInfo UMIAMenuItemListInfomation::MakeSyntheticInfo(const int32 ID) {
    FMIASyntheticInfo Out;
    const auto Item = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(ID);
    if (!Item.ID) return Out;
    TArray<FMIANumItem> Needs;
    if (Item.Kind == EItemKind::IK_Cuisine || Item.Kind2 == EItemKind::IK_Cuisine) {
        const auto Recipe = UMIADatabaseFunctionLibrary::GetMIACookingRecipeInfo(ID);
        if (!Recipe.ID) return Out;
        Needs = Recipe.Materials;
    } else {
        for (const auto& Recipe : UMIADatabaseFunctionLibrary::ReadRows<FMIASyntheticItemInfo>(TEXT("SyntheticItem"))) {
            if (Recipe.Synthesis == ID) { Out.SyntheticId = Recipe.ID; Needs = Recipe.Materials; break; }
        }
    }
    if (!Needs.Num()) return Out;
    Out.ResultItemId = ID;
    for (const auto& Need : Needs) {
        FMIAItem Entry;
        Entry.ID = Need.ID;
        Entry.Num = Need.Num;
        Entry.Work = GetStorageNum(Need.ID);
        Out.Materials.Add(Entry);
    }
    Out.bMultiple = MIAInventory::CraftLimit(Out) > 1;
    return Out;
}

bool UMIAMenuItemListInfomation::IsThrowAwayItem(const FMIAMenuItemInfo& Item) const {
    if (Item.EquipWork != 0) {
        const auto Equipment = GetItemEquipKind(Item.ID);
        if (Equipment == EItemEquipKind::IEK_Accessory ||
            (Equipment == EItemEquipKind::IEK_Clothes && Item.Num <= 1)) return false;
    }
    const auto* Game = UMIAGameInstance::GetGameInstance();
    return !Game || !Game->bIsHelloMode || (Item.ID != 4317 && Item.ID != 4324 && Item.ID != 4373);
}

bool UMIAMenuItemListInfomation::IsRemoveAccessory(const ECostumePart Part, const int32 Index) const {
    return GetAccessoryId(Part, Index) != 0;
}

bool UMIAMenuItemListInfomation::IsReadyToEquip() const {
    if (!GetWorld()) return true;
    const auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(this,0));
    return !Player || !Player->HasGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("Flag.Player.UsingItem"), false));
}

bool UMIAMenuItemListInfomation::IsNewSynthesizeItem(const ESyntheticCategory Category, const int32 ID) const {
    const auto* Game = UMIAGameInstance::GetGameInstance();
    const auto* Flags = Game ? Game->GetFlagManager() : nullptr;
    const auto Recipe = UMIADatabaseFunctionLibrary::GetMIASyntheticItemInfo(ID);
    const int32 Bit = Recipe.Index;
    return Recipe.ID && Recipe.Category == Category && Flags && Bit >= 0 && Flags->SyntheticItemNewFlags.IsValidIndex(Bit/8)
        && (Flags->SyntheticItemNewFlags[Bit/8] & (1 << (Bit & 7))) != 0;
}

bool UMIAMenuItemListInfomation::IsNewedSyntheticCategory(const ESyntheticCategory Category) const {
    for (const auto& Row : UMIADatabaseFunctionLibrary::ReadRows<FMIASyntheticItemInfo>(TEXT("SyntheticItem"))) {
        if (Row.Category == Category && IsNewSynthesizeItem(Category, Row.ID)) return true;
    }
    return false;
}

bool UMIAMenuItemListInfomation::IsNewedSyntheticAll() const {
    for (int32 I = 0; I < static_cast<int32>(ESyntheticCategory::Num); ++I) {
        if (IsNewedSyntheticCategory(ESyntheticCategory(I))) return true;
    }
    return false;
}

bool UMIAMenuItemListInfomation::IsNewDisplay(const int32 ID) const {
    const int32 Index = UMIADatabaseFunctionLibrary::GetItemIndex(ID);
    return Index >= 0 && ItemDisplayFlags.IsValidIndex(Index / 8) && (ItemDisplayFlags[Index / 8] & (1u << (Index & 7))) != 0;
}

bool UMIAMenuItemListInfomation::IsMoveItem(const EMenuItemTabKind From, const EMenuItemTabKind Destination, const FMIAMenuItemInfo& Item) const {
    const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Item.ID);
    if (!Row.ID || !bCtlBox) return false;
    if (From == EMenuItemTabKind::MITK_ItemBox) {
        return Destination == EMenuItemTabKind::MITK_Rucksack &&
            Row.Kind != EItemKind::IK_RuckSack && Row.Kind2 != EItemKind::IK_RuckSack;
    }
    if (From != EMenuItemTabKind::MITK_Rucksack || Destination != EMenuItemTabKind::MITK_ItemBox) return false;
    if (Item.EquipWork != 0) {
        const auto Equipment = GetItemEquipKind(Item.ID);
        if (Equipment == EItemEquipKind::IEK_Accessory ||
            (Equipment == EItemEquipKind::IEK_Clothes && Item.Num <= 1)) return false;
    }
    return CountBoxSpace(Item.ID, 1) == 1;
}

bool UMIAMenuItemListInfomation::IsItemEquipCostume(const EMenuItemTabKind Kind, const int32 Index, const ECostumePart Part) const {
    return true;
}

bool UMIAMenuItemListInfomation::IsItemEquipCarry(const EMenuItemTabKind Kind, const int32 Index, const int32 Slot) const {
    const int32 Id = GetItem(Kind, Index).ID;
    const auto* Attr = GetMenuAttribute();
    if (!Attr || !Attr->EquipItem.AttachItemIds.IsValidIndex(Slot)) return false;
    const int32 Equipped = Attr->EquipItem.AttachItemIds[Slot];
    return Equipped == 0 || Equipped == Id;
}

bool UMIAMenuItemListInfomation::IsItemEquipAccessory(const EMenuItemTabKind Kind, const int32 Index, const ECostumePart Part, const int32 AcceIdx) const {
    return true;
}

bool UMIAMenuItemListInfomation::IsEquipItem(const FMIASelectItemInfo& SelInfo, const EMenuItemTabKind Kind, const FMIAMenuItemInfo& Item) {
    if (SelInfo.Kind == ESelectItemKind::SIK_Carry) return IsItemEquipCarry(Kind, Item.Index, SelInfo.Index);
    if (SelInfo.Kind == ESelectItemKind::SIK_Accessory) return Item.ID > 0 && GetAccessoryId(ECostumePart(SelInfo.Index), SelInfo.Work) == Item.ID;
    return Item.ID > 0 && GetTargetItem(SelInfo.Kind, SelInfo.Index, SelInfo.Work).ID == Item.ID;
}

bool UMIAMenuItemListInfomation::IsCarryThrowAway(const int32 Index) const {
    return IsCarryRemove(Index) && !UMIADatabaseFunctionLibrary::IsImportantItem(GetEquipItemId(Index));
}

bool UMIAMenuItemListInfomation::IsCarryRemove(const int32 Index) const {
    return IsReadyToEquip() && GetEquipItemId(Index) != 0;
}

void UMIAMenuItemListInfomation::InitNewDisplay(const EShopKind eKind) {
    ItemDisplayFlags.Reset();
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (auto* Flags = Game ? Game->GetFlagManager() : nullptr) ItemDisplayFlags = Flags->ItemNewFlags;
    for (const auto& Item : UMIADatabaseFunctionLibrary::ReadRows<FMIAItemInfomation>(TEXT("ItemInfomation"))) {
        if (int32(Item.Retailers) == int32(eKind) + 1 || Item.Index < 0) continue;
        if (ItemDisplayFlags.IsValidIndex(Item.Index / 8)) ItemDisplayFlags[Item.Index/8] &= ~(1 << (Item.Index & 7));
    }
}

void UMIAMenuItemListInfomation::InitMoveVolume(const EMenuItemTabKind Kind) {
    InitialVolume = Kind == EMenuItemTabKind::MITK_Rucksack ? GetWeight(Kind) : float(GetCapacity(Kind));
}

void UMIAMenuItemListInfomation::Initialize(UMIACharacterStatus* InStatus, UObject* InBackPack, const bool bInIsAbys, const bool bInCtlBox, const bool bInCallTent, const bool bInSafeHouse) {
    Status = InStatus;
    Rucksack = InBackPack;
    bIsAbys = bInIsAbys;
    bCtlBox = bInCtlBox;
    bSafeHouse = bInSafeHouse;
}

float UMIAMenuItemListInfomation::GetWeight(const EMenuItemTabKind Kind) const {
    const auto* Bag = BagFor(Kind);
    return Kind == EMenuItemTabKind::MITK_Rucksack && Bag ? Bag->TotalWeight() : 0.f;
}

int32 UMIAMenuItemListInfomation::GetTradeItemMax(const EShopActionKind InAct, const FMIAListItem& ListItem, const int32 Storage) const {
    const auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Game || !ListItem.Item.ID) return 0;
    if (InAct == EShopActionKind::SAK_Sell) return FMath::Min(99, GetThrowAwayNumMax(ListItem.Item));
    const int32 Price = UMIADatabaseFunctionLibrary::GetTradePrice(ListItem.Item.ID, false);
    const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(ListItem.Item.ID);
    int32 Limit = Price > 0 ? FMath::Min(99, Game->Money / Price) : 99;
    if (Row.MaxHave > 0) Limit = FMath::Min(Limit, Row.MaxHave - Storage);
    return FMath::Max(0, Limit);
}

int32 UMIAMenuItemListInfomation::GetTotalNum(const int32 ID) const {
    const auto* Pack = BagFor(EMenuItemTabKind::MITK_Rucksack);
    const auto* Box = BagFor(EMenuItemTabKind::MITK_ItemBox);
    return (Pack ? Pack->Units(ID) : 0) + (Box ? Box->Units(ID) : 0);
}

int32 UMIAMenuItemListInfomation::GetThrowAwayNumMax(const FMIAItem& Item) const {
    const auto* Attr = GetMenuAttribute();
    return Attr && Attr->EquipCostume.EquipmentParts.Contains(Item.ID) ? FMath::Max(0, Item.Num - 1) : Item.Num;
}

FMIAItem UMIAMenuItemListInfomation::GetTargetItem(const ESelectItemKind Kind, const int32 Index, const int32 SlotIdx) const {
    if (Kind == ESelectItemKind::SIK_Carry) return GetEquipItem(Index);
    auto* Attr = GetMenuAttribute();
    if (!Attr) return FMIAItem();
    int32 Id = 0;
    if (Kind == ESelectItemKind::SIK_Accessory) Id = GetAccessoryId(ECostumePart(Index),SlotIdx);
    else if (Kind == ESelectItemKind::SIK_Costume && Attr->EquipCostume.EquipmentParts.IsValidIndex(Index)) Id = Attr->EquipCostume.EquipmentParts[Index];
    return UMIADatabaseFunctionLibrary::MakeMIAItem(Id, 1, -1);
}

int32 UMIAMenuItemListInfomation::GetSyntheticError(const int32 ID) {
    const auto Info = MakeSyntheticInfo(ID);
    if (!Info.ResultItemId) return 4;
    if (Info.SyntheticId) {
        const auto Recipe = UMIADatabaseFunctionLibrary::GetMIASyntheticItemInfo(Info.SyntheticId);
        const auto* Game = UMIAGameInstance::GetGameInstance();
        const auto* Flags = Game ? Game->GetFlagManager() : nullptr;
        const int32 Bit = Recipe.Index;
        if (Flags && Bit >= 0 && Flags->SyntheticItemFlags.IsValidIndex(Bit/8)
            && !(Flags->SyntheticItemFlags[Bit/8] & (1 << (Bit & 7)))) return 1;
    }
    return MIAInventory::CraftLimit(Info) > 0 ? 0 : 3;
}

int32 UMIAMenuItemListInfomation::GetSyntheticCategoryIndex(const ESyntheticCategory InCategory) const {
    return FMath::Max(0, SyntheticCategories.IndexOfByKey(InCategory));
}

ESyntheticCategory UMIAMenuItemListInfomation::GetSyntheticCategory(const int32 Index) const {
    if (!SyntheticCategories.Num()) return ESyntheticCategory(0);
    return SyntheticCategories[SyntheticCategories.IsValidIndex(Index) ? Index : 0];
}

int32 UMIAMenuItemListInfomation::GetSynthesizeItemMax(const int32 ID) {
    return FMath::Min(99, MIAInventory::CraftLimit(MakeSyntheticInfo(ID)));
}

float UMIAMenuItemListInfomation::GetSynthesizeBackpackWeight(const FMIASyntheticInfo& Info, const int32 Num) const {
    float Weight = GetWeight(EMenuItemTabKind::MITK_Rucksack);
    const auto* Pack = BagFor(EMenuItemTabKind::MITK_Rucksack);
    if (!Pack) return Weight;
    for (const auto& Need : Info.Materials) {
        Weight -= FMath::Min(Need.Num * Num, Pack->Units(Need.ID)) * float(UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Need.ID).Weight);
    }
    return Weight + Num * float(UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Info.ResultItemId).Weight);
}

int32 UMIAMenuItemListInfomation::GetStorageNum(const int32 ID) const {
    const auto* Pack = BagFor(EMenuItemTabKind::MITK_Rucksack);
    const auto* Attr = GetMenuAttribute();
    int32 Num = bCtlBox ? GetTotalNum(ID) : (Pack ? Pack->Units(ID) : 0);
    if (Attr && Attr->EquipCostume.EquipmentParts.Contains(ID)) --Num;
    return FMath::Max(0, Num);
}

FMIAEquipCostume UMIAMenuItemListInfomation::GetOriginEquipCostume() const {
    if (const auto* Attr = GetMenuAttribute()) return Attr->EquipCostume;
    FMIAEquipCostume Defaults;
    Defaults.EquipmentParts = {3301, 3501, 3601, 3401, 3701, 3801};
    return Defaults;
}

float UMIAMenuItemListInfomation::GetMoveVolume(const EMenuItemTabKind Kind, const EItemListMenuSubProcess Process, const int32 ID, const int32 Num, const int32 Work) const {
    if (Kind == EMenuItemTabKind::MITK_Rucksack) {
        const float Delta = Num * float(UMIADatabaseFunctionLibrary::GetMIAItemInfomation(ID).Weight);
        if (Process == EItemListMenuSubProcess::ILMSP_ThrowAway || Process == EItemListMenuSubProcess::ILMSP_MoveItembox) return FMath::Max(0.f, InitialVolume - Delta);
        return InitialVolume + Delta;
    }
    const auto* Bag = BagFor(Kind);
    if (Kind == EMenuItemTabKind::MITK_ItemBox && Bag && Num > 0) {
        for (const auto& Slot : Bag->Items) if (Slot.ID == ID && Slot.Work == Work) return InitialVolume;
        return InitialVolume + 1.f;
    }
    return InitialVolume;
}

int32 UMIAMenuItemListInfomation::GetMoveItemMax(const EMenuItemTabKind Kind, const FMIAItem& Item) const {
    if (Kind == EMenuItemTabKind::MITK_Rucksack) return Item.Num;
    if (Kind != EMenuItemTabKind::MITK_ItemBox) return 1;
    const auto* Attr = GetMenuAttribute();
    if (Attr && Attr->EquipCostume.Accessories.ContainsByPredicate([&](const FMIAAccessoryEquipInfo& A){ return A.ID == Item.ID; })) return 0;
    return GetThrowAwayNumMax(Item);
}

FMIAItem UMIAMenuItemListInfomation::GetMIAItem(const EMenuItemTabKind Kind, const int32 Index) const {
    const auto Source = GetItem(Kind, Index);
    FMIAItem Result;
    Result.ID = Source.ID;
    Result.Num = Source.Num;
    Result.Work = Source.Work;
    const auto* Bag = BagFor(Kind);
    Result.EquipWork = Bag && Bag->Items.IsValidIndex(Index) ? Bag->Items[Index].EquipWork : Source.EquipWork;
    return Result;
}

int32 UMIAMenuItemListInfomation::GetMaxCapacity(const EMenuItemTabKind eKind) const {
    return eKind == EMenuItemTabKind::MITK_ItemBox ? BoxSlotLimit : 0;
}

float UMIAMenuItemListInfomation::GetLimitWeight(const EMenuItemTabKind Kind) const {
    const auto* Bag = BagFor(Kind);
    if (!Bag || Kind != EMenuItemTabKind::MITK_Rucksack) return 0.f;
    return (BaseWeightLimit + Bag->AddMaxWeight) * (1.f + Bag->WeightIncreaseRate);
}

TArray<FMIAMenuItemInfo> UMIAMenuItemListInfomation::GetItems(const EMenuItemTabKind Kind, const TArray<uint8>& NewRefineBits, const bool bExcludeEquip) {
    TArray<FMIAMenuItemInfo> Result;
    const auto* Bag = BagFor(Kind);
    if (!Bag) return Result;
    const auto* Attr = GetMenuAttribute();
    const auto* Game = UMIAGameInstance::GetGameInstance();
    const auto Items = Bag->Items;
    for (int32 Index = 0; Index < Items.Num(); ++Index) {
        const auto& Entry = Items[Index];
        const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Entry.ID);
        auto Matches = [&Row](int32 Filter) {
            if (Filter == 0) return true;
            if (!Row.ID) return false;
            static const uint8 Kinds[] = {
                13, 18, 15, 14, 5, 6, 8, 10, 11, 9, 12, 20,
                26, 3, 7, 27, 16, 23, 24, 31, 25, 21, 2, 1
            };
            if (Filter >= 1 && Filter <= int32(UE_ARRAY_COUNT(Kinds))) {
                const auto Wanted = EItemKind(Kinds[Filter - 1]);
                return Row.Kind == Wanted || Row.Kind2 == Wanted;
            }
            const bool bRelic = Row.Kind == EItemKind::IK_Relic || Row.Kind2 == EItemKind::IK_Relic;
            if (Filter == int32(EItemRefineKind::IRK_Sell_Relic)) return bRelic && Row.Price > 0;
            if (Filter == int32(EItemRefineKind::IRK_NotRelic)) return !bRelic && Row.Price > 0;
            if (Filter == int32(EItemRefineKind::IRK_CanEquip)) return (Row.Property & 1) != 0;
            return false;
        };
        if (!Matches(int32(SubRefine))) continue;
        if (Game && Game->bIsHelloMode && SubRefine == EItemRefineKind::IRK_NotRelic &&
            (Entry.ID == 4396 || Entry.ID == 4317 || Entry.ID == 4324)) continue;
        bool bFiltered = false;
        bool bAccepted = false;
        for (int32 Byte = 0; Byte < NewRefineBits.Num() && !bAccepted; ++Byte) {
            if (!NewRefineBits[Byte]) continue;
            bFiltered = true;
            for (int32 Bit = 0; Bit < 8; ++Bit) {
                if ((NewRefineBits[Byte] & (1 << Bit)) && Matches(8 * Byte + Bit)) {
                    bAccepted = true;
                    break;
                }
            }
        }
        if (bFiltered && !bAccepted) continue;
        const bool bEquipped = Kind == EMenuItemTabKind::MITK_Rucksack &&
            (Entry.EquipWork != 0 || (Attr && Attr->EquipItem.AttachItemIds.Contains(Entry.ID)));
        auto IsGarment = [](EItemKind K) { return int32(K) >= 8 && int32(K) <= 12; };
        if (bExcludeEquip && bEquipped && (IsGarment(Row.Kind) || IsGarment(Row.Kind2))) continue;
        auto& Out = Result.AddDefaulted_GetRef();
        Out.Index = Index;
        Out.ID = Entry.ID;
        Out.Num = Entry.Num;
        Out.Work = Entry.Work;
        Out.EquipWork = Entry.EquipWork;
        Out.Icon = bEquipped ? EMenuItemInfoIcon::MIII_Equip : EMenuItemInfoIcon::MIII_None;
    }
    return Result;
}

void UMIAMenuItemListInfomation::GetItemListMenuInfo(const EMenuItemTabKind Kind, const int32 Index, TArray<EItemListMenuSubProcess>& Processes, int32& SelectBit) {
    Processes.Reset();
    SelectBit = 0;
    const auto Item = GetItem(Kind, Index);
    if (!Item.ID) return;
    auto Add = [&](EItemListMenuSubProcess Action, bool Allowed) {
        if (Allowed) SelectBit |= 1 << Processes.Num();
        Processes.Add(Action);
    };
    if (bCtlBox) Add(Kind == EMenuItemTabKind::MITK_ItemBox ? EItemListMenuSubProcess::ILMSP_MoveRuck : EItemListMenuSubProcess::ILMSP_MoveItembox, true);
    Add(EItemListMenuSubProcess::ILMSP_Equip, IsReadyToEquip());
    Add(EItemListMenuSubProcess::ILMSP_Synthesize, CanSynthesizeMenuItem(Item.ID));
    Add(EItemListMenuSubProcess::ILMSP_ThrowAway, Item.Icon != EMenuItemInfoIcon::MIII_Equip && !UMIADatabaseFunctionLibrary::IsImportantItem(Item.ID));
}

EItemEquipKind UMIAMenuItemListInfomation::GetItemEquipKind(const int32 ID) const {
    const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(ID);
    if (Row.Kind == EItemKind::IK_Accessory || Row.Kind2 == EItemKind::IK_Accessory) return EItemEquipKind::IEK_Accessory;
    return GetCostumePartFromId(ID) == ECostumePart::Num ? EItemEquipKind::IEK_Carry : EItemEquipKind::IEK_Clothes;
}

FMIAMenuItemInfo UMIAMenuItemListInfomation::GetItem(const EMenuItemTabKind Kind, const int32 Index) const {
    FMIAMenuItemInfo Out;
    Out.Index = Index;
    if (Kind == EMenuItemTabKind::MITK_Buy && ShopIds.IsValidIndex(Index)) {
        Out.ID = ShopIds[Index];
        Out.Num = 1;
        return Out;
    }
    const auto* Bag = BagFor(Kind);
    if (!Bag || !Bag->Items.IsValidIndex(Index)) return Out;
    const auto& Entry = Bag->Items[Index];
    Out.ID = Entry.ID;
    Out.Num = Entry.Num;
    Out.Work = Entry.Work;
    const auto* Attr = GetMenuAttribute();
    if (Kind == EMenuItemTabKind::MITK_ItemBox) Out.Icon = EMenuItemInfoIcon::MIII_ItemBox;
    else if (Attr && (Attr->EquipItem.AttachItemIds.Contains(Entry.ID) || Attr->EquipCostume.EquipmentParts.Contains(Entry.ID) ||
            Attr->EquipCostume.Accessories.ContainsByPredicate([&](const FMIAAccessoryEquipInfo& A) { return A.ID == Entry.ID; }))) Out.Icon = EMenuItemInfoIcon::MIII_Equip;
    return Out;
}

int32 UMIAMenuItemListInfomation::GetEquipItemId(const int32 Index) const {
    const auto* Attr = GetMenuAttribute();
    if (!Attr || !Attr->EquipItem.AttachItemIds.IsValidIndex(Index)) return 0;
    return Attr->EquipItem.AttachItemIds[Index];
}

FMIAItem UMIAMenuItemListInfomation::GetEquipItem(const int32 Index) const {
    if (!GetMenuAttribute()) return FMIAItem();
    return UMIADatabaseFunctionLibrary::MakeMIAItem(GetEquipItemId(Index), 1, -1);
}

void UMIAMenuItemListInfomation::GetEquipDetail(const FMIAMenuItemInfo& InItem, EItemEquipKind& EquipKind, int32& Index) {
    EquipKind = EItemEquipKind::IEK_Other;
    Index = INDEX_NONE;
    if (static_cast<uint8>(InItem.Icon) != 1) return;
    const auto Kind = GetItemEquipKind(InItem.ID);
    if (Kind == EItemEquipKind::IEK_Carry) {
        const auto* Attr = GetMenuAttribute();
        if (!Attr) return;
        Index = Attr->EquipItem.AttachItemIds.IndexOfByKey(InItem.ID);
        if (Index != INDEX_NONE) EquipKind = Kind;
    } else if (Kind == EItemEquipKind::IEK_Clothes) {
        const auto Part = GetCostumePartFromId(InItem.ID);
        if (Part == ECostumePart::CPK_Rucksack || Part == ECostumePart::Num) return;
        EquipKind = Kind;
        Index = static_cast<int32>(Part);
    }
}

void UMIAMenuItemListInfomation::GetEquipCostumeInfo(const ECostumePart Part, int32& ItemId, TArray<int32>& AccId) {
    ItemId = 0;
    const auto* Attr = GetMenuAttribute();
    if (!Attr) return;
    const int32 Index = static_cast<int32>(Part);
    if (Attr->EquipCostume.EquipmentParts.IsValidIndex(Index)) ItemId = Attr->EquipCostume.EquipmentParts[Index];
    AccId = GetAccessorySlot(Part);
}

int32 UMIAMenuItemListInfomation::GetEquipCostumeId(const ECostumePart Part) const {
    const auto* Attr = GetMenuAttribute();
    const int32 Index = int32(Part);
    if (!Attr || !Attr->EquipCostume.EquipmentParts.IsValidIndex(Index)) return 0;
    return Attr->EquipCostume.EquipmentParts[Index];
}

FMIAEquipCostume UMIAMenuItemListInfomation::GetEquipCostume() const {
    const auto* Attr = GetMenuAttribute();
    FMIAEquipCostume Out;
    if (Attr) Out = Attr->EquipCostume;
    const auto* Game = UMIAGameInstance::GetGameInstance();
    const auto* Pack = Cast<UMIABackPackComponent>(Rucksack.Get());
    const int32 PackId = bIsAbys ? (Pack ? Pack->BackPack.ID : 0) : (Game ? Game->BackPackContents.ID : 0);
    if (Out.EquipmentParts.IsValidIndex(5) && PackId) Out.EquipmentParts[5] = PackId;
    return Out;
}

ECostumePart UMIAMenuItemListInfomation::GetCostumePartFromId(const int32 ID) const {
    const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(ID);
    auto Has = [&](EItemKind Kind) { return Row.Kind == Kind || Row.Kind2 == Kind; };
    if (Has(EItemKind::IK_Hat)) return ECostumePart::CPK_Head;
    if (Has(EItemKind::IK_Tops)) return ECostumePart::CPK_Tops;
    if (Has(EItemKind::IK_Bottom)) return ECostumePart::CPK_Bottoms;
    if (Has(EItemKind::IK_Gloves)) return ECostumePart::CPK_Hand;
    if (Has(EItemKind::IK_Shoes)) return ECostumePart::CPK_Legs;
    if (Has(EItemKind::IK_RuckSack)) return ECostumePart::CPK_Rucksack;
    return ECostumePart::Num;
}

int32 UMIAMenuItemListInfomation::GetChangeCostumeSelectBit() const {
    return (1 << static_cast<int32>(ECostumePart::CPK_Rucksack)) - 1;
}

int32 UMIAMenuItemListInfomation::GetCarryThrowAwayMax(const int32 ItemId) const {
    auto* Bag = BagFor(EMenuItemTabKind::MITK_Rucksack);
    return Bag ? FMath::Min(99, Bag->Units(ItemId)) : 1;
}

int32 UMIAMenuItemListInfomation::GetCarryMoveMax(const int32 ItemId) const {
    const auto* Pack = BagFor(EMenuItemTabKind::MITK_Rucksack);
    if (!Pack || !BagFor(EMenuItemTabKind::MITK_ItemBox)) return 1;
    return CountBoxSpace(ItemId, FMath::Min(99, Pack->Units(ItemId)));
}

int32 UMIAMenuItemListInfomation::GetCapacity(const EMenuItemTabKind eKind) const {
    const auto* Bag = BagFor(eKind);
    return eKind == EMenuItemTabKind::MITK_ItemBox && Bag ? Bag->Items.Num() : 0;
}

TArray<int32> UMIAMenuItemListInfomation::GetAccessorySlot(const ECostumePart Part) const {
    TArray<int32> Slots;
    const auto* Attr = GetMenuAttribute();
    const int32 Index = static_cast<int32>(Part);
    if (!Attr || !Attr->EquipCostume.EquipmentParts.IsValidIndex(Index)) return Slots;
    const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Attr->EquipCostume.EquipmentParts[Index]);
    for (int32 I = 0; I < Row.AccessorySlot; ++I) Slots.Add(GetAccessoryId(Part, I));
    return Slots;
}

int32 UMIAMenuItemListInfomation::GetAccessoryId(const ECostumePart Part, const int32 Index) const {
    if (const auto* Attr = GetMenuAttribute()) {
        for (const auto& Entry : Attr->EquipCostume.Accessories) {
            if (Entry.Part == Part && Entry.Index == Index) return Entry.ID;
        }
    }
    return 0;
}

bool UMIAMenuItemListInfomation::ForcedAddItem(const EMenuItemTabKind Kind, const FMIAItem& InItem) {
    if (Kind != EMenuItemTabKind::MITK_Rucksack && Kind != EMenuItemTabKind::MITK_ItemBox) return false;
    auto* Bag = BagFor(Kind);
    if (!Bag) return false;
    const bool bAddedSlot = AddMenuStacks(*Bag, InItem, false);
    if (Kind == EMenuItemTabKind::MITK_Rucksack) RefreshMenuWeight();
    return bAddedSlot;
}

TArray<EMenuItemTabKind> UMIAMenuItemListInfomation::ExtractMenuTabKinds(const TArray<FMIAMenuItemTabInfo>& Tabs) const {
    TArray<EMenuItemTabKind> Result;
    for (const auto& Tab : Tabs) Result.Add(Tab.Kind);
    return Result;
}

void UMIAMenuItemListInfomation::EquipItem(const FMIASelectItemInfo& SelInfo, const EMenuItemTabKind Kind, const int32 Index, const int32 Num, int32& OldSlot, bool& bDelResize) {
    OldSlot = INDEX_NONE;
    bDelResize = false;
    auto* Attr = EditableAttribute();
    const auto Item = GetItem(Kind,Index);
    if (!Attr || !Item.ID || !IsReadyToEquip()) return;
    if (SelInfo.Kind == ESelectItemKind::SIK_Carry) {
        auto& Slots = Attr->EquipItem.AttachItemIds;
        if (SelInfo.Index < 0 || SelInfo.Index >= 8) return;
        if (Slots.Num() < 8) Slots.SetNumZeroed(8);
        OldSlot = Slots.IndexOfByKey(Item.ID);
        if (OldSlot != INDEX_NONE) Slots.Swap(OldSlot, SelInfo.Index);
        else Slots[SelInfo.Index] = Item.ID;
        UpdateCarrySlot(SelInfo.Index, OldSlot);
    } else if (SelInfo.Kind == ESelectItemKind::SIK_Costume) {
        int32 Part = static_cast<int32>(GetCostumePartFromId(Item.ID));
        if (Part >= 6) return;
        auto& Parts = Attr->EquipCostume.EquipmentParts;
        if (Parts.Num() < 6) Parts.SetNumZeroed(6);
        Parts[Part] = Item.ID;
    } else if (SelInfo.Kind == ESelectItemKind::SIK_Accessory) {
        const ECostumePart Part = ECostumePart(SelInfo.Index);
        if (!GetAccessorySlot(Part).IsValidIndex(SelInfo.Work)) return;
        RemoveAccessory(Part, SelInfo.Work);
        FMIAAccessoryEquipInfo Entry;
        Entry.Part = Part;
        Entry.ID = Item.ID;
        Entry.Index = SelInfo.Work;
        Attr->EquipCostume.Accessories.Add(Entry);
    }
    ReflectOrthParamater();
}

bool UMIAMenuItemListInfomation::DeleteItem(const EMenuItemTabKind Kind, const int32 Index, const int32 Num) {
    auto* Bag = BagFor(Kind);
    if (!Bag || !Bag->Items.IsValidIndex(Index) || Num <= 0 || Num > Bag->Items[Index].Num) return false;
    if ((Bag->Items[Index].Num -= Num) == 0) Bag->Items.RemoveAt(Index);
    return true;
}

TArray<FSimpleTabInfo> UMIAMenuItemListInfomation::CreateSyntheticTabInfo(UObject* Owner, const int32 InPageSize) {
    TArray<FSimpleTabInfo> Tabs;
    SyntheticCategories.Reset();
    const auto Rows = UMIADatabaseFunctionLibrary::ReadRows<FMIASyntheticItemInfo>(TEXT("SyntheticItem"));
    for (int32 I = 0; I < static_cast<int32>(ESyntheticCategory::Num); ++I) {
        FSimpleTabInfo Tab;
        for (const auto& Row : Rows) if (int32(Row.Category) == I) Tab.IdList.Add(Row.ID);
        if (!Tab.IdList.Num()) continue;
        Tab.ListCursor = NewObject<UListCursor>(Owner ? Owner : this);
        Tab.ListCursor->Initialize(Tab.IdList.Num(), InPageSize, 0);
        Tabs.Add(Tab);
        SyntheticCategories.Add(ESyntheticCategory(I));
    }
    return Tabs;
}

TArray<FMIAMenuItemTabInfo> UMIAMenuItemListInfomation::CreateShopTabInfo(UObject* Owner, const TArray<uint8>& InRefBits, const int32 InLineSize, const int32 InPageSize, const int32 InKind) {
    ShopIds.Reset();
    for (const auto& Row : UMIADatabaseFunctionLibrary::ReadRows<FMIAItemInfomation>(TEXT("ItemInfomation"))) {
        if (int32(Row.Retailers) == InKind + 1) ShopIds.Add(Row.ID);
    }
    auto Tabs = CreateMenuTabInfos(Owner, InRefBits, InLineSize, InPageSize, true, ESelectItemKind::SIK_None);
    FMIAMenuItemTabInfo Tab;
    Tab.Kind = EMenuItemTabKind::MITK_Buy;
    Tab.Curosor = NewObject<UBoxCursor>(Owner ? Owner : this);
    Tab.Curosor->Initialize(ShopIds.Num(), FMath::Max(1, InLineSize), FMath::Max(1, InPageSize), 0);
    ChangeTabInfo(Tab, InRefBits, true);
    Tabs.Insert(Tab, 0);
    return Tabs;
}

TArray<FMIAMenuItemTabInfo> UMIAMenuItemListInfomation::CreateMenuTabInfos(UObject* Owner, const TArray<uint8>& InRefBits, const int32 InLineSize, const int32 InPageSize, const bool bIsSelect, const ESelectItemKind InSelKind) {
    TArray<FMIAMenuItemTabInfo> Tabs;
    RefineBits = InRefBits;
    for (auto Kind : { EMenuItemTabKind::MITK_Rucksack, EMenuItemTabKind::MITK_ItemBox, EMenuItemTabKind::MITK_Important }) {
        if (Kind == EMenuItemTabKind::MITK_ItemBox && !bCtlBox) continue;
        if (Kind == EMenuItemTabKind::MITK_Important && bIsSelect) continue;
        FMIAMenuItemTabInfo Tab;
        Tab.Kind = Kind;
        Tab.Curosor = NewObject<UBoxCursor>(Owner ? Owner : this);
        Tab.Curosor->Initialize(0, FMath::Max(1, InLineSize), FMath::Max(1, InPageSize), 0);
        ChangeTabInfo(Tab, InRefBits, true);
        Tabs.Add(Tab);
    }
    return Tabs;
}

int32 UMIAMenuItemListInfomation::CheckItemEquipError(const EMenuItemTabKind Kind, const int32 Index) {
    const auto Item = GetItem(Kind,Index);
    if (Item.ID <= 0 || !IsReadyToEquip()) return 0;
    if (GetItemEquipKind(Item.ID) == EItemEquipKind::IEK_Accessory && !GetMenuAttribute()) return 1;
    return INDEX_NONE;
}

void UMIAMenuItemListInfomation::ChangeTabInfo(FMIAMenuItemTabInfo& Tab, const TArray<uint8>& NewRefineBits, const bool IsResize) {
    RefineBits = NewRefineBits;
    Tab.Items.Reset();
    const auto* Bag = BagFor(Tab.Kind);
    const int32 N = Tab.Kind == EMenuItemTabKind::MITK_Buy ? ShopIds.Num() : Bag ? Bag->Items.Num() : 0;
    for (int32 I = 0; I < N; ++I) Tab.Items.Add(GetItem(Tab.Kind, I));
    if (IsResize && Tab.Curosor) Tab.Curosor->Initialize(Tab.Items.Num(), Tab.Curosor->GetLineSize(), Tab.Curosor->GetPageSize(), Tab.Curosor->GetListIndex());
}

bool UMIAMenuItemListInfomation::CanTradeItem(const EShopActionKind InAct, const FMIAMenuItemInfo& Item, const int32 Storage) {
    FMIAListItem Entry;
    Entry.Item.ID = Item.ID; Entry.Item.Num = Item.Num; Entry.Item.Work = Item.Work;
    return GetTradeItemMax(InAct, Entry, Storage) > 0;
}

bool UMIAMenuItemListInfomation::CanSynthesizeMenuItem(const int32 ID) const {
    return const_cast<UMIAMenuItemListInfomation*>(this)->GetSyntheticError(ID) == 0;
}

bool UMIAMenuItemListInfomation::CanSynthesizeItem(const ESyntheticCategory Category, const int32 ID) const {
    const auto Recipe = UMIADatabaseFunctionLibrary::GetMIASyntheticItemInfo(ID);
    return Recipe.Category == Category && CanSynthesizeMenuItem(Recipe.Synthesis);
}

int32 UMIAMenuItemListInfomation::CanSelectCarryItems(const EMenuItemTabKind Kind, const int32 Index) const {
    int32 Bits = 0;
    for (int32 I = 0; I < 8; ++I) if (IsItemEquipCarry(Kind, Index, I)) Bits |= 1 << I;
    return Bits;
}

void UMIAMenuItemListInfomation::BuyItem(const int32 ID, const int32 Num, const int32 Storage) {
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Game || Num < 1) return;
    FMIAListItem Entry;
    Entry.Item = UMIADatabaseFunctionLibrary::MakeMIAItem(ID, Num, -1);
    if (Num > GetTradeItemMax(EShopActionKind::SAK_Buy, Entry, Storage)) return;
    const int64 Cost = int64(Num) * UMIADatabaseFunctionLibrary::GetTradePrice(ID, false);
    if (Cost >= 0 && Cost <= Game->Money && AddMIAItem(EMenuItemTabKind::MITK_Rucksack, Entry.Item)) Game->Money -= int32(Cost);
}

void UMIAMenuItemListInfomation::AllDeleteItem(const EMenuItemTabKind Kind) {
    if (Kind != EMenuItemTabKind::MITK_Rucksack && Kind != EMenuItemTabKind::MITK_ItemBox) return;
    if (auto* Bag = BagFor(Kind)) Bag->Items.Empty();
    if (Kind == EMenuItemTabKind::MITK_Rucksack) RefreshMenuWeight();
}

bool UMIAMenuItemListInfomation::AddMIAItem(const EMenuItemTabKind Kind, const FMIAItem& InItem) {
    auto* Bag = BagFor(Kind);
    return Bag && Bag->Put(InItem);
}

bool UMIAMenuItemListInfomation::AddItem(const EMenuItemTabKind Kind, const int32 ID, const int32 Num, const int32 Value) {
    if (Kind != EMenuItemTabKind::MITK_Rucksack && Kind != EMenuItemTabKind::MITK_ItemBox) return false;
    auto* Bag = BagFor(Kind);
    if (!Bag) return false;
    FMIAItem Incoming;
    Incoming.ID = ID;
    Incoming.Num = Num;
    Incoming.Work = Value;
    const bool bAddedSlot = ID != 0 && AddMenuStacks(*Bag, Incoming, true);
    if (Kind == EMenuItemTabKind::MITK_Rucksack) RefreshMenuWeight();
    return ID != 0 && !bAddedSlot;
}

const FMIACharacterAttribute* UMIAMenuItemListInfomation::GetMenuAttribute() const {
    if (bIsAbys) return Status.IsValid() ? &Status->Attribute : nullptr;
    auto* Instance = UMIAGameInstance::GetGameInstance();
    return Instance ? &Instance->PlayerAttribute : nullptr;
}

FMIABagBase* UMIAMenuItemListInfomation::BagFor(EMenuItemTabKind Kind) const {
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (Kind == EMenuItemTabKind::MITK_ItemBox) return Game ? &Game->Itembox : nullptr;
    if (Kind == EMenuItemTabKind::MITK_Important) return Game ? &Game->ImportantBag : nullptr;
    if (Kind != EMenuItemTabKind::MITK_Rucksack) return nullptr;
    if (bIsAbys) {
        auto* Pack = Cast<UMIABackPackComponent>(Rucksack.Get());
        return Pack ? &Pack->BackPack : nullptr;
    }
    return Game ? &Game->BackPackContents : nullptr;
}
FMIACharacterAttribute* UMIAMenuItemListInfomation::EditableAttribute() const {
    if (bIsAbys) return Status.IsValid() ? &Status->Attribute : nullptr;
    auto* Game = UMIAGameInstance::GetGameInstance();
    return Game ? &Game->PlayerAttribute : nullptr;
}

void UMIAMenuItemListInfomation::RefreshMenuWeight() const {
    UObject* Bag = Rucksack.Get();
    if (bIsAbys && Bag && Bag->GetClass()->ImplementsInterface(UMIABagInterface::StaticClass())) {
        IMIABagInterface::Execute_UpdateBackpackWeight(Bag);
    }
}

int32 UMIAMenuItemListInfomation::CountBoxSpace(int32 Id, int32 Requested) const {
    const auto* Box = BagFor(EMenuItemTabKind::MITK_ItemBox);
    if (!Box || !Id || Requested <= 0) return 0;
    const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Id);
    if (!Row.ID) return 0;
    const int32 Limit = BoxSlotLimit > 0 ? BoxSlotLimit : 24;
    const int32 StackMax = FMath::Max(Row.MaxHave, 1);
    int64 Room = int64(FMath::Max(0, Limit - Box->Items.Num())) * StackMax;
    for (const auto& Slot : Box->Items) {
        if (Slot.ID == Id && Slot.Num < StackMax) Room += StackMax - Slot.Num;
    }
    return int32(FMath::Min<int64>(Room, Requested));
}

bool UMIAMenuItemListInfomation::AddMenuStacks(FMIABagBase& Bag, const FMIAItem& Incoming, bool bMakeNew) {
    const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Incoming.ID);
    if (!Row.ID || Incoming.Num <= 0) return false;
    const int32 StackMax = FMath::Max(1, Row.MaxHave);
    int32 Left = Incoming.Num;
    TArray<int32> Open;
    if (StackMax > 1) {
        for (int32 Index = 0; Index < Bag.Items.Num(); ++Index) {
            const auto& Slot = Bag.Items[Index];
            if (Slot.ID == Incoming.ID && Slot.Num < StackMax) Open.Add(Index);
        }
        Open.StableSort([&Bag](int32 A, int32 B) { return Bag.Items[A].Num > Bag.Items[B].Num; });
        for (int32 Index : Open) {
            auto& Slot = Bag.Items[Index];
            const int32 Count = FMath::Min(Left, StackMax - Slot.Num);
            Slot.Num += Count;
            Left -= Count;
            if (!Left) return false;
        }
    }
    while (Left > 0) {
        const int32 Count = FMath::Min(Left, StackMax);
        FMIAItem NewEntry = bMakeNew ? UMIADatabaseFunctionLibrary::MakeMIAItem(Incoming.ID, Count, Incoming.Work) : Incoming;
        NewEntry.Num = Count;
        Bag.Items.Add(NewEntry);
        Left -= Count;
    }
    return true;
}
