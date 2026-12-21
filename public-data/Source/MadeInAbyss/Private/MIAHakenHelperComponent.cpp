#include "MIAHakenHelperComponent.h"

UMIAHakenHelperComponent::UMIAHakenHelperComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
}

bool UMIAHakenHelperComponent::CheckEnteredFoundation(AActor* OtherActor, UPrimitiveComponent* OtherComp) {
    return false;
}


