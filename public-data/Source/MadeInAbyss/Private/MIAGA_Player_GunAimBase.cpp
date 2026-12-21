#include "MIAGA_Player_GunAimBase.h"
#include "MIAPlayerBase.h"
#include "MIACharacterStatus.h"
#include "MIASeekerRangedAttackInfoSet.h"
#include "Components/SkeletalMeshComponent.h"
#include "GameFramework/Controller.h"
#include "Engine/World.h"
#include "MIAAnimSeekerInterface.h"
#include "MIAHoldingItem_RangedWeaponBase.h"
#include "MIAProjectileBase.h"
#include "Kismet/GameplayStatics.h"

UMIAGA_Player_GunAimBase::UMIAGA_Player_GunAimBase() {
    this->FireMontage = NULL;
    this->PlayMontage = NULL;
}

void UMIAGA_Player_GunAimBase::OnTick(float deltaTime) {
    if (!RefPlayer || !RefWeapon || !GetWorld()) return;
    FMIAItem Weapon, Ammunition;
    if (RefPlayer->StatusManager) RefPlayer->StatusManager->GetSelectWeapon(Weapon, Ammunition);
    BulletClass = RefWeapon->GetBulletClass(Ammunition.ID);
    if (!BulletClass) BulletClass = DefaultBulletClass;
    const auto* Ranged = RefPlayer->RangedAttackInfoSet;
    const float Range = Ranged ? (Ammunition.ID == 3102 ? Ranged->Gun3102Range : Ranged->GunRange) : 0.f;
    FVector ViewPoint;
    FRotator ViewRotation;
    auto* Controller = RefPlayer->GetController();
    if (Controller) Controller->GetPlayerViewPoint(ViewPoint, ViewRotation);
    else RefPlayer->GetActorEyesViewPoint(ViewPoint, ViewRotation);
    const FVector Direction = ViewRotation.Vector();
    const FVector Muzzle = RefWeapon->SkeletalMeshComponent
        ? RefWeapon->SkeletalMeshComponent->GetSocketLocation(TEXT("MuzzleSocket")) : RefWeapon->GetActorLocation();
    TargetLocation = ViewPoint + Direction * FMath::Max(500.f, Range);
    ActualTargetLocation = TargetLocation;
    FCollisionQueryParams Query(TEXT("Player_AimBase:TargetLocation"), false, RefPlayer);
    FHitResult Hit;
    if (GetWorld()->LineTraceSingleByChannel(Hit, ViewPoint, TargetLocation, ECC_Visibility, Query) && bAimDownSight) {
        const float Weight = FMath::Clamp((Hit.Distance - FVector::Distance(ViewPoint, Muzzle) - 20.f) * 0.005f, 0.f, 1.f);
        ActualTargetLocation = FMath::Lerp(ViewPoint + Direction * 300.f, FVector(Hit.Location), Weight);
    }
    const auto* Predicted = GetWorld()->LineTraceSingleByChannel(Hit, ViewPoint, ActualTargetLocation + Direction, ECC_GameTraceChannel7, Query)
        ? Cast<AMIACharacterBase>(Hit.GetActor()) : nullptr;
    PredictHitEnemy = Predicted && Predicted->HasGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("Actor.Character.Enemy"), false));

    const float Step = deltaTime * 0.125f;
    for (int32 Part = 0; Part < 8; ++Part) {
        if (BulletClass && InitialSpeed > 0.f) {
            FVector Solution = FVector::ZeroVector;
            TArray<AActor*> IgnoreActors;
            IgnoreActors.Add(RefPlayer);
            UGameplayStatics::SuggestProjectileVelocity(this, Solution, Muzzle, ActualTargetLocation, InitialSpeed, false,
                0.f, 0.f, ESuggestProjVelocityTraceOption::DoNotTrace, FCollisionResponseParams::DefaultResponseParam, IgnoreActors);
            PreviewLaunchVelocity = FMath::VInterpTo(PreviewLaunchVelocity, Solution, Step, 10.f);
        }
        if (bAimDownSight && !PreviewLaunchVelocity.IsNearlyZero()) {
            const FRotator Goal = PreviewLaunchVelocity.Rotation();
            PreviewAimRotation = FMath::RInterpTo(PreviewAimRotation, Goal, Step, 10.f);
            UAnimInstance* Anim = RefPlayer->GetMesh() ? RefPlayer->GetMesh()->GetAnimInstance() : nullptr;
            if (Anim && Anim->GetClass()->ImplementsInterface(UMIAAnimSeekerInterface::StaticClass())) {
                IMIAAnimSeekerInterface::Execute_SetAimVectorAndRotator(Anim, TargetLocation, PreviewAimRotation);
            }
        }
    }
    if (bEnableCrosshairSpread) {
        const float Spread = deltaTime * (RefPlayer->InputMoveAxis.Size() * CrosshairModifier_InputMove +
            RefPlayer->InputTurnAxis.Size() * CrosshairModifier_TurnAxis + RefPlayer->InputMouseAxis.Size() * CrosshairModifier_MouseAxis);
        BP_CallCrosshairIncreaseSpread(Spread);
        if (FMath::Abs(Spread) > 0.001f) BP_OnCrosshairMoved();
        else BP_OnCrosshairStopped();
    }
}

void UMIAGA_Player_GunAimBase::OnPlayMontageCompleted() {
    if (bGunMontageComplete) return;
    bGunMontageComplete = true;
    if (RefPlayer) RefPlayer->RemoveGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("Event.Seeker.Attacked"), false));
}

float UMIAGA_Player_GunAimBase::GetAimSpeed() const {
    if (!RefPlayer || !RefPlayer->RangedAttackInfoSet) return 0.f;
    const auto& Speed = RefPlayer->RangedAttackInfoSet->GunAimSpeed;
    const bool Skilled = RefPlayer->StatusManager && RefPlayer->StatusManager->GetSkillNewEffectValue(ESkillEffectKind::SEK_Aim_Speed_Up, ESkillSubCategory(0)) != 0.f;
    return Skilled ? Speed.After : Speed.Before;
}


