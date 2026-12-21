#include "MIACharacterMovementComponent.h"

UMIACharacterMovementComponent::UMIACharacterMovementComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->BrakingDecelerationClimbing = 2048.00f;
    this->bSkipMoveCheckWhenZeroDelta = false;
    this->LimitJumpOffSpeed = 380.00f;
}


