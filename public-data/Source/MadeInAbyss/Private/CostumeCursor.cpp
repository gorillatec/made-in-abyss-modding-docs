#include "CostumeCursor.h"
#include "MIADatabaseFunctionLibrary.h"

UCostumeCursor::UCostumeCursor() {
}

void UCostumeCursor::Update(const FMIAEquipCostume InCostume) {
    Equipment = InCostume;
}

bool UCostumeCursor::PrevSlot(const bool IsLoop) {
    const int32 Count = SlotCount(FocusPart);
    if (Count <= 0) return false;
    if (bOnAccessory) {
        if (FocusSlot == 0) bOnAccessory = false;
        else --FocusSlot;
    } else if (IsLoop) {
        bOnAccessory = true;
        FocusSlot = Count - 1;
    } else return false;
    return true;
}

bool UCostumeCursor::PrevPart(const bool IsLoop) {
    return MovePart(-1, IsLoop);
}

bool UCostumeCursor::NextSlot(const bool IsLoop) {
    const int32 Count = SlotCount(FocusPart);
    if (Count <= 0) return false;
    if (!bOnAccessory) {
        bOnAccessory = true;
        FocusSlot = 0;
    } else if (FocusSlot + 1 < Count) ++FocusSlot;
    else if (IsLoop) bOnAccessory = false;
    else return false;
    return true;
}

bool UCostumeCursor::NextPart(const bool IsLoop) {
    return MovePart(1, IsLoop);
}

void UCostumeCursor::Initialize(const FMIAEquipCostume InCostume, const bool bSelRuck) {
    Equipment = InCostume;
    bAllowRucksack = bSelRuck;
    FocusPart = FocusSlot = 0;
    bOnAccessory = false;
}

void UCostumeCursor::GetFocus(ECostumePart& OutPart, int32& OutIndex) {
    OutPart = static_cast<ECostumePart>(FocusPart);
    OutIndex = bOnAccessory ? FocusSlot : INDEX_NONE;
}

int32 UCostumeCursor::SlotCount(int32 Part) const {
    if (!Equipment.EquipmentParts.IsValidIndex(Part)) return 0;
    const int32 Id = Equipment.EquipmentParts[Part];
    return Id ? UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Id).AccessorySlot : 0;
}

bool UCostumeCursor::MovePart(int32 Step, bool bLoop) {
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
