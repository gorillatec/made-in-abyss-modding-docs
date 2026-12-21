#include "MIAFishingPointHelperComponent.h"

UMIAFishingPointHelperComponent::UMIAFishingPointHelperComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bChangedHoldingItem = false;
}

bool UMIAFishingPointHelperComponent::CheckEnteredCollision(AActor* OtherActor, UPrimitiveComponent* OtherComp) {
    return false;
}


