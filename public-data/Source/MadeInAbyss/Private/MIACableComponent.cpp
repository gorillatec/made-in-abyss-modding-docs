#include "MIACableComponent.h"

UMIACableComponent::UMIACableComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->CableDamping = 0.00f;
    this->bHangActor = false;
}

void UMIACableComponent::InitPosition(const FVector& StartPos, const FVector& EndPos) {
}

void UMIACableComponent::AttractCable(const FVector& Loc) {
}


