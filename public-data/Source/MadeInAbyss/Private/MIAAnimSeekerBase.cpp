#include "MIAAnimSeekerBase.h"

UMIAAnimSeekerBase::UMIAAnimSeekerBase() {
    this->Normal_IdleWalk_A = NULL;
    this->Normal_IdleWalk_B = NULL;
    this->Dash_IdleRun = NULL;
    this->Overweight_IdleWalk = NULL;
    this->DetrimentalEffect_IdleWalkRun = NULL;
    this->AbyssCursing_IdleWalkRun = NULL;
    this->LockOnBlendSpace = NULL;
    this->LockOnBlendSpace_ChargeA = NULL;
    this->LockOnBlendSpace_ChargeB = NULL;
    this->MiddleWaist_IdleWalk = NULL;
    this->RegRope_IdleMove = NULL;
    this->UpperBodyLayeredBlendWeight = 0.00f;
    this->PostUpperBodyLayeredBlendWeight = 0.00f;
    this->LowerBodyLayeredBlendWeight = 0.00f;
    this->LeftArmLayeredBlendWeight = 0.00f;
    this->RightArmLayeredBlendWeight = 0.00f;
    this->LowerBodyBlendWeightAB = 0.00f;
    this->IsEquippingRangedWeapon = false;
    this->AimBlendSpace = NULL;
    this->AimBaseAnim = NULL;
    this->bUseAimOffset = false;
    this->AimYaw = 0.00f;
    this->AimPitch = 0.00f;
    this->AnimPlayRate = 1.00f;
    this->AnimPlayRateRoping = 1.00f;
    this->AnimPlayRateWallClimbing = 1.00f;
    this->MoveVectorScale_LockOn = 1.00f;
    this->MoveVectorScale_RopingLR = 1.00f;
    this->MoveVectorScale_Other = 1.00f;
    this->WeightRate = 0.00f;
    this->DetrimentalEffect_IdleWalkRunWeight = 0.00f;
    this->AbyssCursing_IdleWalkRunWeight = 0.00f;
    this->Normal_IdleWalkRunWeight = 0.00f;
    this->FullChargeWeight = 1.00f;
    this->bDisableLockOnTransition = false;
    this->Climb_Wall_MoveBS = NULL;
    this->Climb_Roping_MoveBS = NULL;
    this->Climb_Roping_AirBS = NULL;
    this->SlidingRoll = 0.00f;
    this->RopeAirRatio = 0.00f;
}

void UMIAAnimSeekerBase::SetOverrideLayeredBlendTargetWeight(EMIASeekerLayeredBlendType BlendType, float Weight) {
}

void UMIAAnimSeekerBase::OnUpdatedMaxWalkSpeed() {
}

void UMIAAnimSeekerBase::OnStateStart(FGameplayTagContainer inTags, FGameplayTagContainer inAddedTags) {
}

void UMIAAnimSeekerBase::OnStateEnd(FGameplayTagContainer inTags, FGameplayTagContainer inRemovedTags) {
}

void UMIAAnimSeekerBase::OnSkillStateChanged(int32 skillId, bool bUnlocked) {
}

void UMIAAnimSeekerBase::OnPostBeginPlay() {
}

void UMIAAnimSeekerBase::OnDetrimentalEffectChangeState() {
}

void UMIAAnimSeekerBase::OnChangeEquippingBackpack(bool bEquippingBackpack) {
}

void UMIAAnimSeekerBase::OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo) {
}

void UMIAAnimSeekerBase::OnAilmentChangeState() {
}


