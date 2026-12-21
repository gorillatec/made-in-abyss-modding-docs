#include "MIAHoldingItem_SmokeCandleTorchBase.h"
#include "Components/ArrowComponent.h"
#include "Components/SphereComponent.h"

AMIAHoldingItem_SmokeCandleTorchBase::AMIAHoldingItem_SmokeCandleTorchBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->EffectParticle = NULL;
    this->EffectParticlePoint = CreateDefaultSubobject<UArrowComponent>(TEXT("EffectParticlePoint"));
    this->EffectCollision = CreateDefaultSubobject<USphereComponent>(TEXT("EffectCollision"));
    this->EffectParticlePoint->SetupAttachment(RootComponent);
    this->EffectCollision->SetupAttachment(RootComponent);
}

void AMIAHoldingItem_SmokeCandleTorchBase::OnPreSelectRingPoint() {
}

void AMIAHoldingItem_SmokeCandleTorchBase::OnExpired() {
}



