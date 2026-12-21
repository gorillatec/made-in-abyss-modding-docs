#include "ParticleModuleCustomData.h"

UParticleModuleCustomData::UParticleModuleCustomData() {
    this->bSpawnModule = true;
    this->bUpdateModule = true;
    this->UpdatedSpawnedParticles = true;
    this->UpdatedTickedParticles = false;
    this->UseLocationFromProvider = true;
    this->UseVelocityFromProvider = true;
    this->UseSizeFromProvider = true;
    this->UseColorFromProvider = true;
    this->UseRotationFromProvider = true;
    this->UseRotationRateFromProvider = true;
}


