#include "MIACapsuleComponent.h"

UMIACapsuleComponent::UMIACapsuleComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bSkipMoveCheckWhenZeroDelta = false;
}


