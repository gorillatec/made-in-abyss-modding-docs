#include "MIABagBase.h"
#include "MIADatabaseFunctionLibrary.h"

FMIABagBase::FMIABagBase() {
    this->AddMaxWeight = 0.00f;
    this->WeightIncreaseRate = 0.00f;
}

int32 FMIABagBase::Units(int32 ItemID) const {
    int32 Total = 0;
    for (const auto& Slot : Items) if (Slot.ID == ItemID) Total += Slot.Num;
    return Total;
}
int32 FMIABagBase::Take(int32 ItemID, int32 Amount) {
    int32 Remain = Amount;
    for (int32 I = 0; I < Items.Num() && Remain > 0; ) {
        if (Items[I].ID != ItemID) { ++I; continue; }
        int32 Used = FMath::Min(Remain, Items[I].Num);
        Remain -= Used;
        Items[I].Num -= Used;
        if (Items[I].Num <= 0) Items.RemoveAt(I);
        else ++I;
    }
    return Amount - Remain;
}
bool FMIABagBase::Put(const FMIAItem& Value) {
    if (Value.ID <= 0 || Value.Num <= 0) return false;
    const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Value.ID);
    if (!Row.ID || (Row.MaxHave > 0 && int64(Units(Value.ID)) + Value.Num > Row.MaxHave)) return false;
    for (auto& Slot : Items) {
        if (Slot.ID == Value.ID && Slot.Work == Value.Work) {
            if (Slot.Num > MAX_int32 - Value.Num) return false;
            Slot.Num += Value.Num;
            return true;
        }
    }
    Items.Add(Value);
    return true;
}
float FMIABagBase::TotalWeight() const {
    float Total = 0.f;
    for (const auto& Slot : Items) Total += Slot.Num * float(UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Slot.ID).Weight);
    return Total;
}
