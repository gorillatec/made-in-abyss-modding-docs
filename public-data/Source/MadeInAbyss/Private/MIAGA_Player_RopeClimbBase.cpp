#include "MIAGA_Player_RopeClimbBase.h"

UMIAGA_Player_RopeClimbBase::UMIAGA_Player_RopeClimbBase() {
    this->bDisableCancelAbilityDueToItemSwap = true;
    this->RefHookedGimmick = NULL;
    this->RefRopeTopArrow = NULL;
    this->RefRopeBottomArrow = NULL;
    this->RefApproachTopArrow = NULL;
    this->RefHookPointArrow = NULL;
    this->RefClimbWallComponent = NULL;
    this->InAirRotSpeed = 60.00f;
    this->ForceScaleA = 9600.00f;
    this->ForceScaleB = 1.00f;
    this->ForceScaleC = 29.00f;
    this->bRegRopeMode = false;
    this->HarnessMesh = NULL;
}

void UMIAGA_Player_RopeClimbBase::PrepareJump() {
}

void UMIAGA_Player_RopeClimbBase::OnTick(float deltaTime) {
}

void UMIAGA_Player_RopeClimbBase::OnStateStarted(FGameplayTagContainer Tags, FGameplayTagContainer addedTags) {
}

void UMIAGA_Player_RopeClimbBase::OnStateEnded(FGameplayTagContainer Tags, FGameplayTagContainer removedTags) {
}

void UMIAGA_Player_RopeClimbBase::OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo) {
}


bool UMIAGA_Player_RopeClimbBase::BP_CheckLineTrace(const UObject* WorldContext, AActor* playerActor, AMIAGimmickBase* hookedGimmick, const EMIAKaginematsuArrowType arrowType) {
    return false;
}


