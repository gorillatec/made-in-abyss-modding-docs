#include "ParticleModuleDecalComponent.h"

UParticleModuleDecalComponent::UParticleModuleDecalComponent() {
    this->bSpawnModule = true;
    this->bUpdateModule = true;
    this->bSupportsRandomSeed = true;
    this->ScaleWithParticleSize = false;
    this->RotateToParticleVelocity = false;
    this->SortOrder = 0;
    this->OptimizeDecalComponentUsage = true;
}


