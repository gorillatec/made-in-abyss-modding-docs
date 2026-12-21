#include "ParticleModuleLocationDonut.h"

UParticleModuleLocationDonut::UParticleModuleLocationDonut() {
    this->bSpawnModule = true;
    this->bSupportsRandomSeed = true;
    this->bRequiresLoopingNotification = true;
    this->MinRadius = 40.00f;
    this->MaxRadius = 55.00f;
    this->SurfaceOnly = false;
    this->IsFlat = false;
}


