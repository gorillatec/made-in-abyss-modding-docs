#include "MIAAnimAIBase.h"
#include "Animation/BlendSpace.h"
#include "Animation/BlendSpaceBase.h"
#include "Engine/World.h"
#include "Animation/AimOffsetBlendSpace.h"
#include "MIAAICharacterBase.h"
#include "GameFramework/CharacterMovementComponent.h"

UMIAAnimAIBase::UMIAAnimAIBase() {
    this->OwningCharacter = NULL;
    this->IdleWalkRun = NULL;
    this->IdleDash = NULL;
    this->IdleWalkRunWeapon = NULL;
    this->IdleWalkRunAiming = NULL;
    this->NumbnessAsset = NULL;
    this->BindAsset = NULL;
    this->IdleStartPosition = 0.26f;
    this->WalkSpeed = 0.00f;
    this->ForwardSpeed = 0.00f;
    this->RightSpeed = 0.00f;
    this->WalkAimAngle = 0.00f;
    this->FlySpeed = 0.00f;
    this->AimType = 0;
    this->AimOffsetAsset = NULL;
    this->BlendSpaceAsset = NULL;
    this->bIsDash = false;
    this->bIsNumbness = false;
    this->bIsBind = false;
    this->bIsBack = false;
    this->MoveBlendWeight = 0.00f;
    this->ZAimBlendWeight = 0.00f;
    this->UpperBlendWeight = 0.00f;
    this->bZWalk = false;
    this->SnapshotAlpha = 0.00f;
}

void UMIAAnimAIBase::WeaponEquip(bool bEquip, bool bWithMotion) {
    WeaponBlendTarget = bEquip ? 1.f : 0.f;
    UpperBlendWeight = 0.f;
    WeaponMotionWeight = bWithMotion ? 1.f : 0.f;
}

void UMIAAnimAIBase::SetZWalk(bool flag) {
    if (!OwningCharacter) return;
    bZWalk = flag;
    if (auto* Move = OwningCharacter->GetCharacterMovement()) Move->bOrientRotationToMovement = !flag;
    if (IdleWalkRun == IdleWalkRunAiming) ZAimBlendWeight = flag ? 1.f : 0.f;
}

void UMIAAnimAIBase::SetWalkAim(float InAimTarget, bool bForce) {
    float MinAngle = 0.f;
    float MaxAngle = 0.f;
    if (const UBlendSpace* Blend = Cast<UBlendSpace>(IdleWalkRun)) {
        const FBlendParameter& Parameter = Blend->GetBlendParameter(1);
        MinAngle = Parameter.Min;
        MaxAngle = Parameter.Max;
    }
    TargetWalkAimAngle = FMath::Clamp(InAimTarget, MinAngle, MaxAngle);
    if (bForce) {
        WalkAimAngle = TargetWalkAimAngle;
    }
}

void UMIAAnimAIBase::SetAimingMode(UBlendSpaceBase* Asset, UAnimMontage* Montage) {
    if (!OwningCharacter) return;
    if (AimType == 1) OwningCharacter->StopAnimMontage();
    if (!Asset) { AimType = 0; return; }
    if (!Asset->IsA<UAimOffsetBlendSpace>()) {
        AimType = 2;
        BlendSpaceAsset = Asset;
        return;
    }
    AimType = 1;
    AimOffsetAsset = Asset;
    if (Montage) OwningCharacter->PlayAnimMontage(Montage);
}

void UMIAAnimAIBase::ResetAimingMode() {
    SetAimingMode(nullptr, nullptr);
}

void UMIAAnimAIBase::GetAimOffsetMax(float& Up, float& Down, float& Right, float& Left) {
    if (!AimOffsetAsset) return;
    Left = AimOffsetAsset->GetBlendParameter(0).Min;
    Right = AimOffsetAsset->GetBlendParameter(0).Max;
    Down = AimOffsetAsset->GetBlendParameter(1).Min;
    Up = AimOffsetAsset->GetBlendParameter(1).Max;
}

void UMIAAnimAIBase::AimingToTarget(const FVector Muzzle, const FVector Target, float InterpSpeed) {
    if (!OwningCharacter || !AimOffsetAsset) return;
    const auto Delta = ((Target - Muzzle).Rotation() - OwningCharacter->GetActorRotation()).GetNormalized();
    float Up, Down, Right, Left;
    GetAimOffsetMax(Up, Down, Right, Left);
    const float Time = GetWorld() ? GetWorld()->GetDeltaSeconds() : 0.f;
    AimOffset.X = FMath::FInterpTo(AimOffset.X, FMath::Clamp(Delta.Yaw, Left, Right), Time, InterpSpeed);
    AimOffset.Y = FMath::FInterpTo(AimOffset.Y, FMath::Clamp(Delta.Pitch, Down, Up), Time, InterpSpeed);
}


