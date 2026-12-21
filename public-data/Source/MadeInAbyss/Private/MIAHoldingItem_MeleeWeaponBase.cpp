#include "MIAHoldingItem_MeleeWeaponBase.h"
#include "Components/SphereComponent.h"
#include "MIACharacterBase.h"

AMIAHoldingItem_MeleeWeaponBase::AMIAHoldingItem_MeleeWeaponBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->HitParticleTemplate = NULL;
    this->CriticalHitParticleTemplate = NULL;
    this->BlockedParticleTemplate = NULL;
    this->bIsAttacking = false;
    this->AttackNotifyId = 0;
    this->BoundingSphereComponent = CreateDefaultSubobject<USphereComponent>(TEXT("BoundingSphereComponent"));
    this->BoundingSphereComponent->SetupAttachment(RootComponent);
}

void AMIAHoldingItem_MeleeWeaponBase::OnComboStart(EMIAComboAttackType atkType) {
}

void AMIAHoldingItem_MeleeWeaponBase::OnComboMotionPlayStart() {
}

void AMIAHoldingItem_MeleeWeaponBase::OnComboMotionPlayEnd() {
}

void AMIAHoldingItem_MeleeWeaponBase::OnComboEnd() {
}

bool AMIAHoldingItem_MeleeWeaponBase::IsInvincible(AActor* Target) const {
    const auto* Chara = Cast<AMIACharacterBase>(Target);
    return Chara && (Chara->HasGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.Sleeping"), false))
        || Chara->HasGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.Guard"), false)));
}









