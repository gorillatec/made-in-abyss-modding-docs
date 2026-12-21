#include "MIAGA_PlayerBase.h"
#include "Kismet/GameplayStatics.h"
#include "Engine/TargetPoint.h"
#include "MIAPlayerBase.h"
#include "MIAAICharacterBase.h"
#include "MIAEnemyBase.h"
#include "MIACharacterStatus.h"
#include "MIASeekerRangedAttackInfoSet.h"
#include "MIASeekerMeleeAttackInfoSet.h"
#include "MIAAbyssControllerInterface.h"
#include "GameFramework/Controller.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "Components/CapsuleComponent.h"
#include "Components/SceneComponent.h"
#include "Engine/World.h"
#include "GameplayTask.h"

UMIAGA_PlayerBase::UMIAGA_PlayerBase() {
    this->RefPlayer = NULL;
    this->bWantUnequipHoldingItem = false;
    this->bWantEquipHoldingItem = false;
    this->bWantRestoreOthersItem = false;
    this->bDisableMove = false;
    this->bForceCloseRingMenu = false;
    this->bKeepButtonPressedR2 = false;
    this->bEndAbilityWhenClosedRingMenu = false;
    this->ReEquipDelayTime = 0.20f;
    this->bDisableCancelAbilityDueToItemSwap = false;
    this->bNotAllowEquip = false;
    this->bSatietyCheck = false;
    this->AnimPlayRate = 1.00f;
    this->bKeepJumpVelocityInAir = false;
    this->KeepJumpVelocityInAirDeceleration = 0.00f;
    this->RefPostprocessCamera = NULL;
    this->RefPostprocessMaterial = NULL;
    this->UpdateJumpVelocityTask = NULL;
}

void UMIAGA_PlayerBase::OnTick_UpdateJumpVelocity(float deltaTime) {
    auto* Movement = RefPlayer ? RefPlayer->GetCharacterMovement() : nullptr;
    const bool bAirborne = Movement && (Movement->MovementMode == MOVE_Flying
        ? Movement->CurrentFloor.FloorDist > 5.f : Movement->IsFalling());
    if (bAirborne) {
        RefPlayer->AddMovementInput(JumpVelocityAtActivation.GetSafeNormal2D(), JumpVelocityAtActivation.Size2D(), true);
    } else if (UpdateJumpVelocityTask) {
        UpdateJumpVelocityTask->EndTask();
    }
}

void UMIAGA_PlayerBase::OnSkillStateChanged(int32 skillId, bool bUnlocked) {
    RefreshRingItemActions();
}

void UMIAGA_PlayerBase::Internal_OnOpenedRingMenu() {
    RefreshRingItemActions();
}

void UMIAGA_PlayerBase::Internal_OnClosedRingMenu() {
    if (!bEndAbilityWhenClosedRingMenu || !RefPlayer) return;
    bRingItemChanged = RefPlayer->GetCurrentHoldingItemId() != RingOpeningItemId;
    HandleRingItemChanged(bRingItemChanged);
    if (bRingItemChanged) K2_EndAbility();
}

FTransform UMIAGA_PlayerBase::GetSequenceTargetPointTransform(const FString& targetPointName) const {
    TArray<AActor*> Points;
    UGameplayStatics::GetAllActorsOfClass(this, ATargetPoint::StaticClass(), Points);
    for (auto* Point : Points) if (Point && (Point->GetName() == targetPointName || Point->ActorHasTag(FName(*targetPointName)))) return Point->GetActorTransform();
    return FTransform::Identity;
}

float UMIAGA_PlayerBase::GetReloadMotionPlayRate() const {
    if (!RefPlayer || !RefPlayer->RangedAttackInfoSet) return 0.f;
    const auto& Reload = RefPlayer->RangedAttackInfoSet->BowReloadPlayRate;
    const bool bUpgraded = RefPlayer->StatusManager &&
        RefPlayer->StatusManager->GetSkillNewEffectValue(ESkillEffectKind::SEK_Loading_Speed_Up, ESkillSubCategory(0)) != 0.f;
    return bUpgraded ? Reload.After : Reload.Before;
}

FMIAPlayerForwardChargeInfo UMIAGA_PlayerBase::CheckForwardChargeToTarget(AActor* TargetActor, const FMIASeekerMeleeAttackInfo& attackInfo, bool bOnlyRangeCheck) {
    FMIAPlayerForwardChargeInfo Result;
    auto* Target = Cast<AMIAAICharacterBase>(TargetActor);
    if (!Target || !RefPlayer || !RefPlayer->MeleeAttackInfoSet || !RefPlayer->GetCapsuleComponent()) return Result;
    const auto* Capsule = RefPlayer->GetCapsuleComponent();
    const FVector Origin = RefPlayer->GetActorLocation();
    const bool bDodging = Target->HasGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.Dodging"), false));
    Result.EnemyLoc = bDodging && DodgeStartLocation.IsSet() ? DodgeStartLocation.GetValue() : Target->GetActorLocation();
    Result.TargetLoc = Target->GetActorLocation();
    auto* World = RefPlayer->GetWorld();
    if (bDodging && Target->IsA<AMIAEnemyBase>() && DodgeChargeLocation.IsSet()) {
        Result.TargetLoc = Target->GetJackUpLocation(DodgeChargeLocation.GetValue(), Capsule->GetScaledCapsuleHalfHeight());
    } else if (World) {
        TArray<FVector> Points;
        if (Target->IsA<AMIAEnemyBase>()) {
            for (auto* Part : Target->GetComponentsByTag(USceneComponent::StaticClass(), TEXT("ChargeTarget"))) {
                if (auto* ScenePart = Cast<USceneComponent>(Part)) Points.Add(ScenePart->GetComponentLocation());
            }
        }
        if (!Points.Num()) Points.Add(Result.TargetLoc);
        const float HalfHeight = Capsule->GetScaledCapsuleHalfHeight();
        const auto Shape = FCollisionShape::MakeCapsule(Capsule->GetScaledCapsuleRadius(), HalfHeight);
        const FCollisionQueryParams Query(TEXT("ChargeTargetLocations"), false, RefPlayer);
        float Best = TNumericLimits<float>::Max();
        for (const auto& Point : Points) {
            const FVector Raised = Target->GetJackUpLocation(Point, HalfHeight);
            TArray<FHitResult> Hits;
            if (World->SweepMultiByChannel(Hits, Origin, Raised, FQuat::Identity, ECC_GameTraceChannel9, Shape, Query)) {
                for (const auto& Hit : Hits) {
                    if (Hit.bBlockingHit && Hit.GetActor() == Target && Hit.Distance < Best) {
                        Best = Hit.Distance;
                        Result.TargetLoc = Hit.Location;
                    }
                }
            }
        }
    }
    const FVector Delta = Result.TargetLoc - Origin;
    Result.ModTargetLoc = Result.TargetLoc;
    Result.Distance = Delta.Size();
    const float Range = FMath::Max(attackInfo.Param.AttackRange, Capsule->GetUnscaledCapsuleRadius());
    const bool bAllowed = Delta.Z <= RefPlayer->MeleeAttackInfoSet->ForwardChargeLimitHeight && Target->GetMovementMode() != MOVE_Flying;
    if (Result.Distance <= Range) {
        Result.bValid = true;
        Result.bIsInAttackRange = bAllowed;
    } else if (Result.Distance <= attackInfo.Param.ForwardChargeRange && bAllowed) {
        Result.bValid = true;
        Result.ModTargetLoc -= Delta.GetSafeNormal() * Range;
        FHitResult Obstruction;
        const FCollisionQueryParams Query(TEXT("AttackBase:ForwardTrace"), false, RefPlayer);
        Result.bNeedCharge = World && !World->SweepSingleByChannel(Obstruction, Origin, Result.ModTargetLoc,
            FQuat::Identity, ECC_GameTraceChannel1, FCollisionShape::MakeSphere(Capsule->GetUnscaledCapsuleRadius()), Query);
    }
    return Result;
}

void UMIAGA_PlayerBase::RefreshRingItemActions() {
    if (!RefPlayer || !RefPlayer->StatusManager) return;
    auto* Controller = RefPlayer->GetController();
    if (!Controller || !Controller->GetClass()->ImplementsInterface(UMIAAbyssControllerInterface::StaticClass())) return;
    FMIAItem Weapon, Setting;
    RefPlayer->StatusManager->GetSelectWeapon(Weapon, Setting);
    const auto Other = RefPlayer->StatusManager->GetSelectOthers();
    if (Weapon.ID == 0xf3d) {
        IMIAAbyssControllerInterface::Execute_SetHoldingKindFlag(Controller, 1, RefPlayer->StatusManager->CanUseRingItemById(Weapon.ID));
    }
    if (Other.ID != 0) {
        IMIAAbyssControllerInterface::Execute_SetHoldingKindFlag(Controller, 2, RefPlayer->StatusManager->CanUseRingItemById(Other.ID));
    }
}
