#include "MIACharacterBase.h"
#include "FootIKComponent.h"
#include "MIAAbilitySystemComponent.h"
#include "MIAActionVoiceComponent.h"
#include "MIACharacterMovementComponent.h"
#include "MIAAnimInstanceBase.h"
#include "MIAAIControllerBase.h"
#include "MIACharaComponentInterface.h"
#include "MIAHoldingItemManagerComponent.h"
#include "Navigation/PathFollowingComponent.h"
#include "Components/SkeletalMeshComponent.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "Components/CapsuleComponent.h"
#include "MIAGameplayAbilitySet.h"
#include "Abilities/GameplayAbility.h"
#include "Engine/World.h"
#include "MIAGA_CharacterBase.h"
#include "MIAGA_Player_Sleep.h"

AMIACharacterBase::AMIACharacterBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer.SetDefaultSubobjectClass<UMIACharacterMovementComponent>(TEXT("CharMoveComp"))) {
    this->AbilitySystemComponent = CreateDefaultSubobject<UMIAAbilitySystemComponent>(TEXT("AbilitySystemComponent"));
    this->GameplayAbilitySet = NULL;
    this->AttributeSet = NULL;
    this->bAbilitiesInitialized = 0;
    this->FootIKComponent = CreateDefaultSubobject<UFootIKComponent>(TEXT("FootIKComponent"));
    this->ActionVoiceComponent = CreateDefaultSubobject<UMIAActionVoiceComponent>(TEXT("ActionVoiceComponent"));
    this->RefAnimInstance = NULL;
    this->CharacterLevel = 1;
    this->bIsDisabled = false;
    this->bIsHided = false;
    this->bDisableSoundNotify = false;
    this->bDisableEffectNotify = false;
    this->bDisableFacialNotify = false;
    this->LookAtClampOutside = 10.00f;
    this->LookAtClampInside = 10.00f;
    this->bUseSignificance = true;
    this->DefaultSignificance = EMIASignificanceLevel::Middle;
    this->SignificanceDistance = 5000.00f;
}

bool AMIACharacterBase::TryActivateAbilityByTagWithArgument(FGameplayTag Tag, const FMIAExecAbilityArgument& args) {
    if (!TryActivateAbilityByTag(Tag)) return false;
    auto* Activated = Cast<UMIAGA_CharacterBase>(AbilitySystemComponent->GetCurrentAbility(Tag));
    if (Activated) {
        Activated->BP_SetArgument(args);
        if (auto* SleepAbility = Cast<UMIAGA_Player_Sleep>(Activated)) {
            SleepAbility->SetSleepPreviewArgument(args);
        }
    }
    return true;
}

bool AMIACharacterBase::TryActivateAbilityByTag(FGameplayTag Tag) {
    if (!GameplayAbilitySet || !AbilitySystemComponent || !Tag.IsValid()) return false;
    const auto* Entry = GameplayAbilitySet->Abilities.Find(Tag);
    return Entry && Entry->GameplayAbilityClass && AbilitySystemComponent->TryActivateAbilityByClass(Entry->GameplayAbilityClass, true);
}

void AMIACharacterBase::StartSpecificationMovementMode(TEnumAsByte<EMovementMode> Mode, EMIACustomMovementMode customMode, bool bCheatFlying) {
    auto* Move = GetCharacterMovement();
    if (!Move) return;
    Move->SetMovementMode(Mode, static_cast<uint8>(customMode));
    Move->StopMovementImmediately();
    if (bCheatFlying && Mode == MOVE_Flying) Move->bCheatFlying = true;
}

void AMIACharacterBase::SetUseLookAt(bool bUseLookAt) {
    if (UMIAAnimInstanceBase* Anim = Cast<UMIAAnimInstanceBase>(RefAnimInstance)) {
        Anim->bUseLookAt = bUseLookAt;
    }
}

void AMIACharacterBase::SetTickInterval(float Interval) {
    SavedTickInterval = Interval;
    const bool bEnabled = Interval >= 0.f;
    SetActorTickEnabled(bEnabled);
    SetActorTickInterval(Interval);
    auto Configure = [Interval, bEnabled](UActorComponent* Component) {
        if (Component) {
            Component->SetComponentTickEnabled(bEnabled);
            Component->SetComponentTickInterval(Interval);
        }
    };
    Configure(GetMesh());
    Configure(FootIKComponent);
    Configure(GetCharacterMovement());
    if (auto* AI = Cast<AMIAAIControllerBase>(GetController())) {
        Configure(AI->GetPathFollowingComponent());
    }
}

void AMIACharacterBase::SetMaxAccel(bool bMaxAccel) {
    if (auto* Move = GetCharacterMovement()) Move->bForceMaxAccel = bMaxAccel;
}

void AMIACharacterBase::SetLookAtTargetActor(AActor* Actor, bool bReset) {
    if (!RefAnimInstance) return;
    RefAnimInstance->LookAtTargetActor = Actor;
    RefAnimInstance->bUseLookAt = Actor != nullptr;
    if (bReset && Actor) RefAnimInstance->CurrentLookAtLocation = Actor->GetActorLocation();
}

void AMIACharacterBase::SetLookAtClampForEyes(float Outside, float Inside) {
    if (RefAnimInstance) {
        RefAnimInstance->LookAtClampOutside = Outside;
        RefAnimInstance->LookAtClampInside = Inside;
    }
}

void AMIACharacterBase::SetHide(bool bHide) {
    bIsHided = bHide || bIsDisabled || GetIsDead();
    SetActorHiddenInGame(bIsHided);
    SetActorEnableCollision(!bIsHided);

    // Explicit hides suspend ticks. Keep the normal interval for the next show.
    const float Previous = SavedTickInterval;
    SetTickInterval(bHide ? -1.f : Previous);
    SavedTickInterval = Previous;
}

void AMIACharacterBase::SetHealth(float NewHealth) {
    // The shipped base method returns immediately. Derived characters own their health.
    (void)NewHealth;
}

void AMIACharacterBase::SetDisable(bool bDisable) {
    bIsDisabled = bDisable;
    SetHide(bDisable);
}

void AMIACharacterBase::SetCheatFlying(bool bCheatFlying) {
    if (GetCharacterMovement()) GetCharacterMovement()->bCheatFlying = bCheatFlying;
}

bool AMIACharacterBase::SetCharacterLevel(int32 NewLevel) {
    return false;
}

void AMIACharacterBase::SetAnimInstanceClass(UClass* NewClass) {
    if (GetMesh()) {
        GetMesh()->SetAnimInstanceClass(NewClass);
        RefAnimInstance = Cast<UMIAAnimInstanceBase>(GetMesh()->GetAnimInstance());
    }
}

void AMIACharacterBase::ResetLookAtClampForEyes() {
    SetLookAtClampForEyes(LookAtClampOutside, LookAtClampInside);
}

void AMIACharacterBase::ResetGameplayTag() {
    CharacterTags.Reset();
}

void AMIACharacterBase::RemoveGameplayTags(const FGameplayTagContainer& TagContainer) {
}

void AMIACharacterBase::RemoveGameplayTag(FGameplayTag Tag) {
    CharacterTags.RemoveTag(Tag);
}

void AMIACharacterBase::ReleaseTrap(ETrapType TrapType) {
    OnReleaseTrap(TrapType);
}

void AMIACharacterBase::OnReleaseTrap_Implementation(ETrapType TrapType) {
}





bool AMIACharacterBase::OnBindByTrap_Implementation(ETrapType TrapType, float& BindTime) {
    BindTime = GetBindTimeByTrap(TrapType);
    return BindTime > 0.f;
}

void AMIACharacterBase::OnAbilityEnded(UGameplayAbility* Ability) {
}

void AMIACharacterBase::OnAbilityActivated(UGameplayAbility* Ability) {
}

void AMIACharacterBase::Knockback(const FVector KnockbackDir, float LaunchVelocity) {
}

void AMIACharacterBase::JackUpLocations(TArray<FVector>& Locations, float jackUpHeight) {
    for (FVector& Point : Locations) Point = GetJackUpLocation(Point, jackUpHeight);
}

bool AMIACharacterBase::IsTrapTarget(ETrapType TrapType) const {
    return false;
}

bool AMIACharacterBase::IsCheatFlying() const {
    return GetCharacterMovement() && GetCharacterMovement()->bCheatFlying;
}

bool AMIACharacterBase::HasGameplayTag(const FGameplayTag& Tag) const {
    return CharacterTags.HasTag(Tag);
}

bool AMIACharacterBase::HasAnyMatchingGameplayTags(const FGameplayTagContainer& TagContainer) const {
    return IGameplayTagAssetInterface::HasAnyMatchingGameplayTags(TagContainer);
}

FVector AMIACharacterBase::GetUnderLocation_Implementation() const {
    FVector Location = GetActorLocation();
    if (const auto* Capsule = GetCapsuleComponent()) {
        Location.Z -= Capsule->GetComponentScale().Z * Capsule->GetUnscaledCapsuleHalfHeight();
    }
    return Location;
}

FVector AMIACharacterBase::GetShotTargetClosestLocation(const AActor* Shooter, const bool bWeak) const {
    FVector Point = GetActorLocation();
    if (!GetMesh() || !Shooter) return Point;
    if (bWeak && GetMesh()->DoesSocketExist(TEXT("head"))) return GetMesh()->GetSocketLocation(TEXT("head"));
    if (GetMesh()->GetClosestPointOnCollision(Shooter->GetActorLocation(), Point) < 0.f) return GetActorLocation();
    return Point;
}

FVector AMIACharacterBase::GetRootMotionVelocity() const {
    const auto* Move = GetCharacterMovement();
    return Move ? Move->AnimRootMotionVelocity : FVector::ZeroVector;
}

void AMIACharacterBase::GetOwnedGameplayTags(FGameplayTagContainer& TagContainer) const {
    TagContainer.Reset();
    if (AbilitySystemComponent) {
        AbilitySystemComponent->GetOwnedGameplayTags(TagContainer);
    }
    TagContainer.AppendTags(CharacterTags);
}

float AMIACharacterBase::GetMoveSpeed() const {
    return 0.0f;
}

float AMIACharacterBase::GetMovementSpeedScale() {
    return 0.0f;
}

TEnumAsByte<EMovementMode> AMIACharacterBase::GetMovementMode() const {
    if (const auto* Move = GetCharacterMovement()) return Move->MovementMode;
    return MOVE_None;
}

float AMIACharacterBase::GetMaxHealth() const {
    return 1000.f;
}

FVector AMIACharacterBase::GetJackUpLocation(const FVector& Location, float jackUpHeight) const {
    FVector Result = Location;
    UWorld* World = GetWorld();
    if (!World) return Result;
    FHitResult Hit;
    const FCollisionQueryParams Params(TEXT("CharaBase:JackUp"), false, this);
    if (World->LineTraceSingleByChannel(Hit, Location, Location - FVector(0.f, 0.f, jackUpHeight),
                                       ECC_GameTraceChannel1, Params)) {
        Result.Z = Hit.ImpactPoint.Z + jackUpHeight;
    }
    return Result;
}

bool AMIACharacterBase::GetIsDead() const {
    // The base class has no health storage. AI and player subclasses supply it.
    return false;
}

float AMIACharacterBase::GetHealth() const {
    return 1000.f;
}

void AMIACharacterBase::GetChargeTargetLocations(TArray<FVector>& Locations, const bool bWeak) const {
}

FVector AMIACharacterBase::GetChargeTargetClosestLocation(const ACharacter* Character, TEnumAsByte<ECollisionChannel> TraceChannel, const bool bWeak) {
    return FVector{};
}

int32 AMIACharacterBase::GetCharacterLevel() const {
    return 0;
}

AMIACharacterBase* AMIACharacterBase::GetCDO() {
    return GetClass()->GetDefaultObject<AMIACharacterBase>();
}

float AMIACharacterBase::GetBindTimeByTrap(ETrapType TrapType) const {
    return 0.0f;
}

AActor* AMIACharacterBase::FindIdealNearestTarget(const TArray<AActor*>& InActors, const float FOVDegree, const float BonusDist) {
    const FVector Origin = GetActorLocation();
    const FVector Forward = GetActorRotation().Vector();
    const float MinDot = FMath::Cos(FMath::DegreesToRadians(0.5f * FOVDegree));
    TMap<float, AActor*> ByScore;
    for (AActor* Candidate : InActors) {
        if (!Candidate) continue;
        FVector Offset = Candidate->GetActorLocation() - Origin;
        const float Distance = Offset.Size();
        Offset.Normalize();
        const float Dot = FVector::DotProduct(Forward, Offset);
        if (Dot >= MinDot) ByScore.Add(Distance - Dot * BonusDist * Dot * Dot, Candidate);
    }
    ByScore.KeySort([](float A, float B) { return A < B; });
    return ByScore.Num() ? ByScore.CreateConstIterator().Value() : nullptr;
}

void AMIACharacterBase::EndSpecificationMovementMode(TEnumAsByte<EMovementMode> forceMode) {
    auto* Move = GetCharacterMovement();
    if (!Move) return;
    const EMovementMode NextMode = forceMode == MOVE_None
        ? (Move->IsFalling() ? MOVE_Falling : MOVE_Walking) : forceMode.GetValue();
    Move->SetMovementMode(NextMode);
    Move->bCheatFlying = false;
}

void AMIACharacterBase::EnableFootIK(bool bEnable) {
    if (FootIKComponent) FootIKComponent->EnableUpdateIK(bEnable);
}

void AMIACharacterBase::EnableCollisionForWorldCollision(bool bEnable) {
    if (auto* Capsule = GetCapsuleComponent()) {
        const auto Response = bEnable ? ECR_Block : ECR_Ignore;
        Capsule->SetCollisionResponseToChannel(ECC_WorldStatic, Response);
        Capsule->SetCollisionResponseToChannel(ECC_WorldDynamic, Response);
    }
}

void AMIACharacterBase::DumpGameplayTags(bool bIsDisplay) const {
}

void AMIACharacterBase::DisableFootIK(bool bDisable) {
    if (FootIKComponent) FootIKComponent->EnableUpdateIK(!bDisable);
}

void AMIACharacterBase::DisableCollisionForWorldCollision(bool bDisable) {
    EnableCollisionForWorldCollision(!bDisable);
}

bool AMIACharacterBase::CanActivateAbilityByTag(FGameplayTag Tag) const {
    if (!Tag.IsValid() || !AbilitySystemComponent) return false;
    for (const auto& Spec : AbilitySystemComponent->GetActivatableAbilities()) {
        if (!Spec.Ability || !Spec.Ability->AbilityTags.HasTag(Tag)) continue;
        const auto* Info = AbilitySystemComponent->AbilityActorInfo.Get();
        return Info && Info->OwnerActor.IsValid() && Info->AvatarActor.IsValid()
            && Spec.Ability->CanActivateAbility(Spec.Handle, Info);
    }
    return false;
}

void AMIACharacterBase::Call_OnStateStart(FGameplayTagContainer inTags, FGameplayTagContainer addedTags) {
}

void AMIACharacterBase::Call_OnStateEnd(FGameplayTagContainer inTags, FGameplayTagContainer removedTags) {
}

void AMIACharacterBase::BranchHasAnyMatchingGameplayTags(EMIAErrorCodeEnum& OutPin, const FGameplayTagContainer TagContainer) {
    OutPin = IGameplayTagAssetInterface::HasAnyMatchingGameplayTags(TagContainer)
        ? EMIAErrorCodeEnum::Succsess : EMIAErrorCodeEnum::Failed;
}

bool AMIACharacterBase::BindByTrap(ETrapType TrapType, float& BindTime) {
    BindTime = 0.f;
    return IsTrapTarget(TrapType) && OnBindByTrap(TrapType, BindTime);
}

void AMIACharacterBase::AddGameplayTags(const FGameplayTagContainer& TagContainer) {
    CharacterTags.AppendTags(TagContainer);
}

void AMIACharacterBase::AddGameplayTag(FGameplayTag Tag) {
    CharacterTags.AddTag(Tag);
}

UAbilitySystemComponent* AMIACharacterBase::GetAbilitySystemComponent() const {
    return AbilitySystemComponent;
}

bool AMIACharacterBase::HasMatchingGameplayTag(FGameplayTag TagToCheck) const {
    return IGameplayTagAssetInterface::HasMatchingGameplayTag(TagToCheck);
}

bool AMIACharacterBase::HasAllMatchingGameplayTags(const FGameplayTagContainer& TagContainer) const {
    return IGameplayTagAssetInterface::HasAllMatchingGameplayTags(TagContainer);
}

void AMIACharacterBase::SetActorHiddenInGame(bool bNewHidden) {
    const bool bChanged = IsHidden() != bNewHidden;
    Super::SetActorHiddenInGame(bNewHidden);
    if (bChanged) {
        OnHiddenInGame(bNewHidden);
    }
    if (auto* Items = FindComponentByClass<UMIAHoldingItemManagerComponent>()) {
        Items->SetHide(bNewHidden);
    }
    for (UActorComponent* Component : GetComponents()) {
        if (IsValid(Component) && Component->GetClass()->ImplementsInterface(UMIACharaComponentInterface::StaticClass())) {
            IMIACharaComponentInterface::Execute_SetHide(Component, bNewHidden);
        }
    }
}
