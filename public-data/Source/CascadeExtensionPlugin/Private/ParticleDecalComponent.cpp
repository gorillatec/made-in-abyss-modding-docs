#include "ParticleDecalComponent.h"

UParticleDecalComponent::UParticleDecalComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->ModuleID = 0;
    this->TimeLeftUntilDestruction = 5.00f;
}


