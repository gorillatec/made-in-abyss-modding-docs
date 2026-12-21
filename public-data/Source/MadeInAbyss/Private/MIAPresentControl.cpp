#include "MIAPresentControl.h"
#include "MIAMenuItemListInfomation.h"
#include "MIADatabaseFunctionLibrary.h"

UMIAPresentControl::UMIAPresentControl() {
}

void UMIAPresentControl::Initialize(UMIACharacterStatus* InStatus, UObject* InBackPack, const bool bInIsAbys) {
    PresentList = NewObject<UMIAMenuItemListInfomation>(this);
    PresentList->Initialize(InStatus, InBackPack, bInIsAbys, false, false, false);
}

TArray<FMIAMenuItemInfo> UMIAPresentControl::GetItems(const EItemKind InKind, const int32 InWork) {
    TArray<FMIAMenuItemInfo> Found;
    if (!PresentList) return Found;
    for (int32 I = 0; ; ++I) {
        const auto Entry = PresentList->GetItem(EMenuItemTabKind::MITK_Rucksack, I);
        if (!Entry.ID) break;
        const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Entry.ID);
        if ((Row.Kind == InKind || Row.Kind2 == InKind) && (InWork < 0 || InWork == Entry.Work)) Found.Add(Entry);
    }
    return Found;
}

int32 UMIAPresentControl::GetCarryEquipSlot(const int32 ItemId) const {
    if (PresentList) for (int32 I = 0; I < 8; ++I) if (PresentList->GetEquipItemId(I) == ItemId) return I;
    return INDEX_NONE;
}

bool UMIAPresentControl::DeleteItem(const FMIAMenuItemInfo& InItem) {
    return PresentList && PresentList->DeleteItem(EMenuItemTabKind::MITK_Rucksack, InItem.Index, 1);
}


