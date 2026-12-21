#include "MIAAsyncSortMenuItems.h"
#include "MIADatabaseFunctionLibrary.h"

UMIAAsyncSortMenuItems::UMIAAsyncSortMenuItems() {
}

UMIAAsyncSortMenuItems* UMIAAsyncSortMenuItems::AsyncSortMenuItems(UObject* WorldContextObject, const TArray<FMIAMenuItemInfo>& InItems, const EItemSortKind InKind, const EItemSortOrder InOrder) {
    auto* Task = NewObject<UMIAAsyncSortMenuItems>();
    Task->SortedItems = InItems;
    Task->SortBy = InKind;
    Task->bDescending = InOrder == EItemSortOrder::ISO_Descending;
    if (WorldContextObject) Task->RegisterWithGameInstance(WorldContextObject);
    return Task;
}

void UMIAAsyncSortMenuItems::Activate() {
    TMap<int32, float> Keys;
    for (const auto& Entry : SortedItems) {
        const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Entry.ID);
        float Key = Row.SortId;
        switch (SortBy) {
        case EItemSortKind::ISK_Possession: Key = Entry.Index; break;
        case EItemSortKind::ISK_Weight: Key = Row.Weight; break;
        case EItemSortKind::ISK_Grade: Key = Row.Grade; break;
        case EItemSortKind::ISK_WeaponKind:
        case EItemSortKind::ISK_ClothesKind:
        case EItemSortKind::ISK_Kind: Key = int32(Row.Kind); break;
        case EItemSortKind::ISK_AcceSlot: Key = Row.AccessorySlot; break;
        case EItemSortKind::ISK_Attack: Key = Row.Offensive; break;
        case EItemSortKind::ISK_Defense: Key = Row.Defensive; break;
        case EItemSortKind::ISK_RcyHealth: Key = UMIADatabaseFunctionLibrary::GetMIACookingRecipeInfo(Row.ID).RecoveryLife; break;
        case EItemSortKind::ISK_RcyHunger: Key = UMIADatabaseFunctionLibrary::GetMIACookingRecipeInfo(Row.ID).RecoverySatiety; break;
        case EItemSortKind::ISK_RcyStamina: Key = UMIADatabaseFunctionLibrary::GetMIACookingRecipeInfo(Row.ID).RecoveryStamina; break;
        default: break;
        }
        Keys.Add(Entry.ID, Key);
    }
    SortedItems.StableSort([&](const FMIAMenuItemInfo& A, const FMIAMenuItemInfo& B) {
        return bDescending ? Keys[A.ID] > Keys[B.ID] : Keys[A.ID] < Keys[B.ID];
    });
    Completed.Broadcast(SortedItems);
    SetReadyToDestroy();
}
