#include "MIAGAPostEffectComponent.h"

UMIAGAPostEffectComponent::UMIAGAPostEffectComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->DelayTime = 0.00f;
    this->RefPostprocessMaterial = NULL;
    this->ParticleTemplate = NULL;
    this->SpawnedParticle = NULL;
}


