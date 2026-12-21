#include "MIAHoldingItem_BowBase.h"

AMIAHoldingItem_BowBase::AMIAHoldingItem_BowBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->IdleToAimMontage = NULL;
    this->ShotMontage = NULL;
    this->AimIdleMontage = NULL;
    this->AimOffsetShotMontage = NULL;
    this->FitArrowComponent = NULL;
    this->HandAttachedArrowComponent = NULL;
}

void AMIAHoldingItem_BowBase::OnClosedRingMenu() {
}

void AMIAHoldingItem_BowBase::CreateFitArrow(int32 ArrowItemId) {
}


