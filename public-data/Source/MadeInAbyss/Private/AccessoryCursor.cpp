#include "AccessoryCursor.h"
#include "MIADatabaseFunctionLibrary.h"

UAccessoryCursor::UAccessoryCursor() {
}

bool UAccessoryCursor::PrevSlot(const bool IsLoop) {
    const int32 Count = SlotCount(FocusPart);
    if (Count <= 1 || (!IsLoop && FocusSlot == 0)) return false;
    FocusSlot = (FocusSlot + Count - 1) % Count;
    return true;
}

bool UAccessoryCursor::PrevPart(const bool IsLoop) {
    return MovePart(-1, IsLoop);
}

bool UAccessoryCursor::NextSlot(const bool IsLoop) {
    const int32 Count = SlotCount(FocusPart);
    if (Count <= 1 || (!IsLoop && FocusSlot >= Count - 1)) return false;
    FocusSlot = (FocusSlot + 1) % Count;
    return true;
}

bool UAccessoryCursor::NextPart(const bool IsLoop) {
    return MovePart(1, IsLoop);
}

void UAccessoryCursor::Initialize(const FMIAEquipCostume InCostume) {
    Equipment = InCostume;
    FocusPart = FocusSlot = 0;
    for (int32 I = 0; I < Equipment.EquipmentParts.Num(); ++I) {
        if (SlotCount(I) > 0) { FocusPart = I; break; }
    }
}

void UAccessoryCursor::GetFocus(ECostumePart& OutPart, int32& OutIndex) {
    OutPart = static_cast<ECostumePart>(FocusPart);
    OutIndex = bOnAccessory ? FocusSlot : INDEX_NONE;
}

int32 UAccessoryCursor::SlotCount(int32 Part) const {
    if (!Equipment.EquipmentParts.IsValidIndex(Part)) return 0;
    const int32 Id = Equipment.EquipmentParts[Part];
    return Id ? UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Id).AccessorySlot : 0;
}

bool UAccessoryCursor::MovePart(int32 Step, bool bLoop) {
    const int32 Count = bOnAccessory ? Equipment.EquipmentParts.Num() : (bAllowRucksack ? 6 : 5);
    for (int32 I = 1; I < Count; ++I) {
        int32 Part = FocusPart + I * Step;
        if (Part < 0 || Part >= Count) {
            if (!bLoop) return false;
            Part = (Part + Count) % Count;
        }
        if (bOnAccessory) {
            if (!bAllowRucksack && Part == 5) continue;
            const int32 Slots = SlotCount(Part);
            if (Slots <= 0) continue;
            FocusSlot = FMath::Min(FocusSlot, Slots - 1);
        }
        FocusPart = Part;
        return true;
    }
    return false;
}
