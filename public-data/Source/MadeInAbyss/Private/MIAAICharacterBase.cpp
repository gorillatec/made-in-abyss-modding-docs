#include "MIAAICharacterBase.h"
#include "MIAAbnormalState.h"
#include "MIAHoldingItemManagerComponent.h"
#include "Templates/SubclassOf.h"
#include "MIAAnimAIBase.h"
#include "MIAAIControllerBase.h"
#include "BrainComponent.h"
#include "UCelCharaComponent.h"
#include "MIAAIHumanBareHandsSet.h"
#include "MIAAIHumanWeaponSet.h"
#include "MIAHoldingItemBase.h"
#include "MIADatabaseFunctionLibrary.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "Engine/World.h"
#include "MIASupporterComboSet.h"
#include "MIASupporterComboInfo.h"
#include "LibMovement.h"
#include "LibUtilities.h"
#include "Kismet/GameplayStatics.h"
#include "NavigationSystem.h"
#include "MIACharacterBlueprintLibrary.h"
#include "Components/SkeletalMeshComponent.h"
#include "Components/CapsuleComponent.h"
#include "Animation/BlendSpace.h"
#include "NavigationPath.h"
#include "Math/RotationMatrix.h"

AMIAAICharacterBase::AMIAAICharacterBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->BTAsset = NULL;
    this->BBAsset = NULL;
    this->IdleWalkRunAsset = NULL;
    this->IdleDashAsset = NULL;
    this->NumbnessAsset = NULL;
    this->BindAsset = NULL;
    this->BindDamageAsset = NULL;
    this->TrapAsset = NULL;
    this->TrapDamageAsset = NULL;
    this->NavAgentSize = ENavMeshAgentEnum::MEDIUM;
    this->DefaultWalkSpeed = 300.00f;
    this->DefaultDashSpeed = 600.00f;
    this->EvadeDistanceScale = 1.00f;
    this->FlySpeed = 0.00f;
    this->WalkInterp = 1.00f;
    this->DashInterp = 3.00f;
    this->AttentionPoint = 200.00f;
    this->WalkAimInterp = 3.00f;
    this->bOverwriteAxisValue = false;
    this->bCanKnockback = true;
    this->bCanBack = false;
    this->bSpawnSequence = false;
    this->bSetTargetActor = false;
    this->bStopAIDuringDamage = true;
    this->DamagePlayAllMin = 0;
    this->DamagePlayAllMax = 0;
    this->bPhyColsDisableDeath = false;
    this->Airtime = 0.00f;
    this->bIsEnemy = false;
    this->AbnormalState = CreateDefaultSubobject<UMIAAbnormalState>(TEXT("AbnormalState"));
    this->OldAbnormalState = 0;
    this->bUseGroundingDirection = false;
    this->DamageThresholdSmall = 380.00f;
    this->DamageThresholdMedium = 600.00f;
    this->DamageAnimIndex = 0;
    this->StandingOffsetY = 0.00f;
    this->RefAnimAI = NULL;
    this->DrawDistanceAlpha = 1.00f;
    this->AIController = NULL;
    this->HumanBareHandsSet = NULL;
    this->HumanWeaponSet = NULL;
    this->WeaponID = 0;
    this->BulletID = 0;
    this->bWeaponEquipped = false;
    this->HoldingItemManagerComponent = CreateDefaultSubobject<UMIAHoldingItemManagerComponent>(TEXT("HoldingItemManagerComponent"));
    this->RefWeapon = NULL;
    this->WeaponBP = NULL;
    this->BulletBP = NULL;
    this->BulletInitialSpeed = 800.00f;
    this->AttackTimeMin = 2.00f;
    this->AttackTimeMax = 6.00f;
    this->HoldRate = 100.00f;
    this->EvadeRate = 40.00f;
    this->BurstCount = 2;
    this->SparseRadius = 50.00f;
    this->IsPriorityToWeakPoint = false;
}

UAnimMontage* AMIAAICharacterBase::WeaponEquip(bool bEquip, bool bWithMotion) {
    bWeaponEquipped = bEquip;
    if (RefWeapon) RefWeapon->Hide(!bEquip);
    if (RefAnimAI) {
        if (bEquip && HumanWeaponSet) RefAnimAI->IdleWalkRun = HumanWeaponSet->EquipedIdleWalkRun;
        else if (HumanBareHandsSet) RefAnimAI->IdleWalkRun = HumanBareHandsSet->IdleWalkRun;
    }
    return bEquip && bWithMotion && HumanWeaponSet ? HumanWeaponSet->ShootingMotions.Prepare : nullptr;
}

void AMIAAICharacterBase::StopAI() {
    if (!AIController) {
        return;
    }
    AIController->StopMovement();
    UBrainComponent* Brain = AIController->GetBrainComponent();
    if (Brain && Brain->IsRunning()) {
        Brain->StopLogic(FString());
    }
}


void AMIAAICharacterBase::SetSpawnSequence(bool bFlag) {
    if (bSpawnSequence == bFlag) return;
    bSpawnSequence = bFlag;
    if (bFlag) StopAI();
}

void AMIAAICharacterBase::SetMoveSpeed(const float Speed) {
    CurrentMoveSpeed = Speed;
    if (auto* Movement = GetCharacterMovement()) {
        Movement->MaxWalkSpeed = Movement->MaxFlySpeed = Speed;
        if (bIsEnemy) Movement->MaxAcceleration = 100000.f;
    }
}

void AMIAAICharacterBase::SetGhostLocation() {
    GhostOrigin = GetActorLocation();
    if (auto* Player = UGameplayStatics::GetPlayerCharacter(this, 0)) GhostPlayer = Player->GetActorLocation();
}

void AMIAAICharacterBase::SetAlpha(const float Alpha) {
    if (auto* Cel = FindComponentByClass<UUCelCharaComponent>()) {
        CharacterAlpha = Alpha;
        Cel->Alpha = Alpha * (bSpawnSequence ? 1.f : DrawDistanceAlpha);
    }
}

void AMIAAICharacterBase::RestartAI() {
    if (!AIController || !RefAnimAI || bIsDisabled || GetIsDead() ||
        RefAnimAI->bIsNumbness || RefAnimAI->bIsBind || bBlockAIRestart) {
        return;
    }
    UBrainComponent* Brain = AIController->GetBrainComponent();
    if (Brain && !Brain->IsRunning()) {
        EventRestartAI();
        Brain->RestartLogic();
    }
}





















void AMIAAICharacterBase::OnAbnormalStateChangeState() {
    if (!AbnormalState) return;
    const uint8 StateMask = static_cast<uint8>(AbnormalState->GetAbnormalStateBitMask());
    const uint8 Changed = OldAbnormalState ^ StateMask;
    OldAbnormalState = StateMask;
    if (Changed & 2) OnNotifyRedPoison((StateMask & 2) != 0);
    if (Changed & 1) OnNotifyBluePoison((StateMask & 1) != 0);
    if ((Changed & 8) && NumbnessAsset && RefAnimAI) {
        RefAnimAI->bIsNumbness = (StateMask & 8) != 0;
        RestartAI();
        OnNotifyNumbness(RefAnimAI->bIsNumbness);
    }
}

void AMIAAICharacterBase::MoveStopAndReset() {
    ChangeMoveSpeed(false);
    if (AIController) AIController->StopMovement();
    if (RefAnimAI) RefAnimAI->ResetWalkTarget();
    ConsumeMovementInputVector();
    if (GetCharacterMovement()) GetCharacterMovement()->StopMovementImmediately();
}

void AMIAAICharacterBase::IsAlive(EMIABoolEnum& OutPin) {
    OutPin = GetIsDead() ? EMIABoolEnum::_False : EMIABoolEnum::_True;
}

void AMIAAICharacterBase::InstantDeath() {
    SetHealth(0.f);
    StopAI();
}

UAnimMontage* AMIAAICharacterBase::GetStandupMontage() {
    const FMIAAIHumanDamageMontages* Data = bWeaponEquipped
        ? (HumanWeaponSet ? &HumanWeaponSet->DamageMontages : nullptr)
        : (HumanBareHandsSet ? &HumanBareHandsSet->DamageMontages : nullptr);
    if (!Data) return nullptr;
    return GetIsDead() ? Data->KnockdownToDead : Data->KnockdownToStandup;
}

float AMIAAICharacterBase::GetOptimalShootingDistance() {
    const float Random = FMath::FRand();
    const float Weight = 1.f - FMath::Cos(Random * PI - HALF_PI);
    const float Outer = Random < 0.5f ? RangeLimits.X : RangeLimits.Z;
    return FMath::Lerp(RangeLimits.Y, Outer, Weight);
}

float AMIAAICharacterBase::GetMovingLendth() {
    return GetWorld() ? GetVelocity().Size() * GetWorld()->GetDeltaSeconds() : 0.f;
}

UAnimMontage* AMIAAICharacterBase::GetLandMontage() {
    if (bWeaponEquipped) return HumanWeaponSet ? HumanWeaponSet->LandMontages : nullptr;
    return HumanBareHandsSet ? HumanBareHandsSet->LandMontages : nullptr;
}

UAnimMontage* AMIAAICharacterBase::GetKnockDownMontage() {
    const FMIAAIHumanDamageMontages* Data = bWeaponEquipped
        ? (HumanWeaponSet ? &HumanWeaponSet->DamageMontages : nullptr)
        : (HumanBareHandsSet ? &HumanBareHandsSet->DamageMontages : nullptr);
    if (!Data) return nullptr;
    return Data->StandingToDead;
}

bool AMIAAICharacterBase::GetGroundingDirection(FRotator& Direction) {
    const auto* Capsule = GetCapsuleComponent();
    auto* World = GetWorld();
    if (!World || !Capsule) return false;
    const FVector Scale = Capsule->GetComponentScale();
    const float Radius = FMath::Min(Scale.X, Scale.Y) * Capsule->GetUnscaledCapsuleRadius();
    const FVector Front = FRotator(0.f, GetActorRotation().Yaw, 0.f).Vector() * Radius;
    FCollisionQueryParams Params(TEXT("GetGroundingDirection"), false);
    FVector Contacts[4];
    for (int32 I = 0; I < 4; ++I) {
        const FVector Center = GetUnderLocation() + FRotator(0.f, 90.f * I, 0.f).RotateVector(Front);
        const FVector Lift(0.f, 0.f, 100.f);
        FHitResult Hit;
        if (!World->LineTraceSingleByChannel(Hit, Center + Lift, Center - Lift, ECC_GameTraceChannel2, Params)) return false;
        Contacts[I] = Hit.ImpactPoint;
    }
    Direction.Pitch = FRotationMatrix::MakeFromX(Contacts[0] - Contacts[2]).Rotator().Pitch;
    Direction.Yaw = GetActorRotation().Yaw;
    Direction.Roll = FRotationMatrix::MakeFromX(Contacts[3] - Contacts[1]).Rotator().Pitch;
    return true;
}

FVector AMIAAICharacterBase::GetForwardLocation(float Distance) {
    return GetActorLocation() + GetActorForwardVector() * Distance;
}

UAnimMontage* AMIAAICharacterBase::GetFallMontage() {
    if (bWeaponEquipped) return HumanWeaponSet ? HumanWeaponSet->FallMontages : nullptr;
    return HumanBareHandsSet ? HumanBareHandsSet->FallMontages : nullptr;
}

void AMIAAICharacterBase::GetEvadeMontage(EMIAErrorCodeEnum& OutPin, const FVector EvadeDir, UAnimMontage*& OutMontage) {
    OutMontage = nullptr;
    if (!bWeaponEquipped && HumanBareHandsSet) OutMontage = HumanBareHandsSet->EvadeMontage;
    else if (HumanWeaponSet && HumanWeaponSet->EvadeMontages.Num()) {
        const auto& Evades = HumanWeaponSet->EvadeMontages;
        const float Heading = FRotator::ClampAxis(EvadeDir.Rotation().Yaw - GetActorRotation().Yaw);
        OutMontage = Evades[FMath::RoundToInt(Heading * Evades.Num() / 360.f) % Evades.Num()];
    }
    OutPin = OutMontage ? EMIAErrorCodeEnum::Succsess : EMIAErrorCodeEnum::Failed;
}

void AMIAAICharacterBase::GetDamageMontageAndSection(EMIAErrorCodeEnum& OutPin, UAnimMontage*& OutMontage, FName& OutSection) {
    OutPin = EMIAErrorCodeEnum::Failed;
    const FMIAAIHumanDamageMontages* Montages = bWeaponEquipped
        ? (HumanWeaponSet ? &HumanWeaponSet->DamageMontages : nullptr)
        : (HumanBareHandsSet ? &HumanBareHandsSet->DamageMontages : nullptr);
    if (!Montages) {
        return;
    }
    if (DamageAnimIndex == 0) {
        if (!Montages->Small.IsValidIndex(DamageSectionIndex)) return;
        OutMontage = Montages->Small[DamageSectionIndex];
    } else if (DamageAnimIndex == 1) {
        const int32 Index = DamageSectionIndex == 1 ? 1 : 0;
        if (!Montages->Midium.IsValidIndex(Index)) return;
        OutMontage = Montages->Midium[Index];
    } else {
        OutMontage = Montages->Large;
    }
    OutPin = EMIAErrorCodeEnum::Succsess;
}

UAnimMontage* AMIAAICharacterBase::GetComboMontage() {
    return MotionRow().Montage;
}

void AMIAAICharacterBase::ForceShow() {
    AMIACharacterBase::SetHide(false);
}

void AMIAAICharacterBase::FindTargetInCone(const TSubclassOf<AActor> ActorClass, const FGameplayTagContainer TagContainer, float DistanceMin, float DistanceMax, float HalfAngle, const FName& KeyName) {
    if (!AIController) return;
    TArray<AActor*> Candidates;
    ULibUtilities::GetAllActorsOfGameplayTags(this, ActorClass, TagContainer, true, Candidates);
    float Best = MAX_flt;
    AActor* Found = nullptr;
    for (auto* Candidate : Candidates) {
        if (!Candidate || Candidate == this) continue;
        float Distance = 0.f, Yaw = 0.f;
        EMIAErrorCodeEnum Check;
        ULibMovement::CheckConeAndDistance(Check, Distance, Yaw, this, Candidate, DistanceMin, DistanceMax, HalfAngle);
        if (Check == EMIAErrorCodeEnum::Succsess && FMath::Abs(Yaw) < Best) {
            Best = FMath::Abs(Yaw);
            Found = Candidate;
        }
    }
    AIController->SetBlackboardValueAsActor(KeyName, Found);
}

FVector AMIAAICharacterBase::FindCircledLocation(EMIAErrorCodeEnum& OutPin, const FVector Center, const float RadiusMin, const float RadiusMax) {
    OutPin = EMIAErrorCodeEnum::Failed;
    auto* Nav = FNavigationSystem::GetCurrent<UNavigationSystemV1>(GetWorld());
    for (int32 I=0; Nav && I<16; ++I) {
        const auto Goal = Center + FRotator(0, FMath::FRandRange(0.f,360.f), 0).Vector() * FMath::FRandRange(RadiusMin, RadiusMax);
        FNavLocation Projected;
        if (Nav->ProjectPointToNavigation(Goal, Projected)) {
            OutPin = EMIAErrorCodeEnum::Succsess;
            return Projected.Location;
        }
    }
    return Center;
}


void AMIAAICharacterBase::CopyAppearance(AActor* Src) {
    UMIACharacterBlueprintLibrary::CopyAppearance(Src, this, true);
    auto* Anim = GetMesh() ? GetMesh()->GetAnimInstance() : nullptr;
    RefAnimInstance = Cast<UMIAAnimInstanceBase>(Anim);
    RefAnimAI = Cast<UMIAAnimAIBase>(Anim);
    if (!RefAnimAI) return;
    auto* CharacterOwner = Cast<AMIAAICharacterBase>(RefAnimAI->TryGetPawnOwner());
    RefAnimAI->OwningCharacter = CharacterOwner;
    if (!CharacterOwner) return;
    if (const auto* Bare = CharacterOwner->HumanBareHandsSet) {
        if (Bare->IdleWalkRun) RefAnimAI->IdleWalkRun = Bare->IdleWalkRun;
        if (const auto* WeaponSet = CharacterOwner->HumanWeaponSet) {
            if (WeaponSet->EquipedIdleWalkRun) RefAnimAI->IdleWalkRunWeapon = WeaponSet->EquipedIdleWalkRun;
            if (WeaponSet->AimedIdleWalkRun) RefAnimAI->IdleWalkRunAiming = WeaponSet->AimedIdleWalkRun;
        }
    } else {
        if (auto* BaseWalk = CharacterOwner->IdleWalkRunAsset) {
            RefAnimAI->IdleWalkRun = RefAnimAI->IdleWalkRunAiming = BaseWalk;
        }
        if (CharacterOwner->IdleDashAsset) RefAnimAI->IdleDash = CharacterOwner->IdleDashAsset;
    }
    if (CharacterOwner->NumbnessAsset) RefAnimAI->NumbnessAsset = CharacterOwner->NumbnessAsset;
}

float AMIAAICharacterBase::ComboStart(const int32 InComboNo, AActor* Target) {
    ActiveCombo = FMIASupporterComboSet();
    for (const auto& Row : UMIADatabaseFunctionLibrary::ReadRows<FMIASupporterComboSet>(TEXT("SupporterComboSet"))) {
        if (Row.SetID == InComboNo) { ActiveCombo = Row; break; }
    }
    ComboInfo.ComboCount = 0;
    ComboInfo.bNeedCharge = false;
    ComboInfo.ComboTarget = Target;
    if (Target) ComboInfo.TargetLoc = Target->GetActorLocation();
    return ActiveCombo.ChargeTime;
}

void AMIAAICharacterBase::ComboNext(EMIAErrorCodeEnum& OutPin) {
    OutPin = EMIAErrorCodeEnum::Failed;
    if (ComboInfo.ComboCount + 1 < ActiveCombo.MotionList.Num()) {
        ++ComboInfo.ComboCount;
        OutPin = EMIAErrorCodeEnum::Succsess;
    }
}

void AMIAAICharacterBase::ComboForwardMove(float deltaTime, const AMIACharacterBase* Target, EMIAAIChargeCheckEnum& OutPin) {
    CheckForwardChargeToTarget(const_cast<AMIACharacterBase*>(Target), OutPin);
    if (OutPin != EMIAAIChargeCheckEnum::Assault || !Target) return;
    const auto Motion = MotionRow();
    ComboInfo.TargetLoc = Target->GetActorLocation();
    ComboInfo.ModTargetLoc = ComboInfo.TargetLoc - (ComboInfo.TargetLoc - GetActorLocation()).GetSafeNormal2D() * Motion.AttackRange;
    SetActorLocation(FMath::VInterpConstantTo(GetActorLocation(), ComboInfo.ModTargetLoc, deltaTime, Motion.ForwardChargeSpeed), true);
}

void AMIAAICharacterBase::ComboEnd() {
    ComboInfo.ComboTarget.Reset();
    ComboInfo.bNeedCharge = false;
    ActiveCombo.MotionList.Reset();
    if (GetCharacterMovement()) GetCharacterMovement()->StopMovementImmediately();
}

int32 AMIAAICharacterBase::CheckNavMeshMove(const FVector InStart, const FVector InGoal, FVector& OutGoalPoint, const float AcceptableRadius) {
    OutGoalPoint = FVector::ZeroVector;
    if (!GetWorld()) return 0;
    const auto* Path = UNavigationSystemV1::FindPathToLocationSynchronously(this, InStart, InGoal, this);
    if (!Path || Path->PathPoints.Num() < 2) return 0;
    OutGoalPoint = Path->PathPoints.Last();
    return FVector::Dist2D(InGoal, OutGoalPoint) > AcceptableRadius ? 0 : Path->PathPoints.Num();
}

void AMIAAICharacterBase::CheckForwardChargeToTarget(AMIACharacterBase* Target, EMIAAIChargeCheckEnum& OutPin) {
    OutPin = EMIAAIChargeCheckEnum::NotMove;
    if (!Target) return;
    const auto Motion = MotionRow();
    const float D = FVector::Dist2D(Target->GetActorLocation(), GetActorLocation());
    ComboInfo.bNeedCharge = D > Motion.AttackRange;
    if (ComboInfo.bNeedCharge) OutPin = D <= Motion.AttackRange + Motion.ForwardChargeRange ? EMIAAIChargeCheckEnum::Assault : EMIAAIChargeCheckEnum::NotReach;
}

void AMIAAICharacterBase::ChangeMoveSpeed(bool bDash) {
    if (RefAnimAI) RefAnimAI->bIsDash = bDash;
    CurrentMoveSpeed = bDash ? DashSpeedValue : WalkSpeedValue;
    if (auto* Movement = GetCharacterMovement()) {
        Movement->MaxWalkSpeed = Movement->MaxFlySpeed = CurrentMoveSpeed;
        Movement->MaxAcceleration = MovementAcceleration;
    }
    MovementInterp = bDash ? DashInterp : WalkInterp;
}

float AMIAAICharacterBase::GetHealth() const {
    return CurrentHealth;
}

float AMIAAICharacterBase::GetMaxHealth() const {
    return MaximumHealth;
}

bool AMIAAICharacterBase::GetIsDead() const {
    return CurrentHealth <= 0.f;
}

void AMIAAICharacterBase::SetHealth(float NewHealth) {
    if (CurrentHealth > 0.f && NewHealth <= 0.f) {
        AddGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.Death"), false));
    }
    CurrentHealth = NewHealth;
}

void AMIAAICharacterBase::SetHide(bool bHide) {
    const bool bSleeping = HasGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.Sleeping"), false));
    Super::SetHide(bHide || bSleeping);
    if (bIsHided && !bSleeping) {
        StopAI();
    } else {
        RestartAI();
    }
    if (!bHide) {
        StopAnimMontage();
    }
    if (WeaponID && RefAnimAI && HoldingItemManagerComponent && bWeaponEquipped == bHide) {
        bWeaponEquipped = !bHide;
        RefAnimAI->WeaponEquip(bWeaponEquipped, false);
        if (WeaponState != 20) {
            HoldingItemManagerComponent->ChangeHoldingItem(bWeaponEquipped ? WeaponID : 0);
            RefWeapon = HoldingItemManagerComponent->CurrentHoldingItem;
        }
    }
}

EWeaponKind AMIAAICharacterBase::GetEquippedWeaponKind() const {
    if (WeaponState == 20) return EWeaponKind::WK_FireCannon;
    return UMIADatabaseFunctionLibrary::GetItemWeaponKind(WeaponID);
}

FMIASupporterComboInfo AMIAAICharacterBase::MotionRow() const {
    if (ActiveCombo.MotionList.IsValidIndex(ComboInfo.ComboCount)) {
        const auto Id = ActiveCombo.MotionList[ComboInfo.ComboCount];
        for (const auto& Row : UMIADatabaseFunctionLibrary::ReadRows<FMIASupporterComboInfo>(TEXT("SupporterComboInfo"))) {
            if (Row.MotionID == Id) return Row;
        }
    }
    return FMIASupporterComboInfo();
}
