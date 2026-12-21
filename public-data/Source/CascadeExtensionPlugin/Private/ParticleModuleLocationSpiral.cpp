#include "ParticleModuleLocationSpiral.h"

UParticleModuleLocationSpiral::UParticleModuleLocationSpiral() {
    this->bSpawnModule = true;
    this->bSupportsRandomSeed = true;
    this->bRequiresLoopingNotification = true;
    this->DeltaAngle = 4.00f;
    this->EllipseA = 25.00f;
    this->EllipseB = 15.00f;
    this->FalloffFactor = 1.00f;
}


