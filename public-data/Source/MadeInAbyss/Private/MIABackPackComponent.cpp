#include "MIABackPackComponent.h"

UMIABackPackComponent::UMIABackPackComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
}

int32 UMIABackPackComponent::GetHaveItemNumExcEqWork_Implementation(int32 ItemId) const {
    int32 Total = 0;
    for (const auto& Item : BackPack.Items) {
        if (Item.ID == ItemId) Total += FMath::Max(0, Item.Num - (Item.EquipWork != 0 ? 1 : 0));
    }
    return Total;
}

int32 UMIABackPackComponent::GetDurableItemIndex_Implementation(int32 ItemId) const {
    int32 Selected = INDEX_NONE;
    int32 Work = INDEX_NONE;
    for (int32 I = 0; I < BackPack.Items.Num(); ++I) {
        const auto& Item = BackPack.Items[I];
        if (Item.ID == ItemId && (Work == INDEX_NONE || Item.Work < Work)) {
            Selected = I;
            Work = Item.Work;
        }
    }
    return Selected;
}

void UMIABackPackComponent::UpdateBackpackWeight_Implementation() {
    CachedWeight = BackPack.TotalWeight();
}
