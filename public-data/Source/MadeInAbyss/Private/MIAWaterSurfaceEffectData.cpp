#include "MIAWaterSurfaceEffectData.h"

FMIAWaterSurfaceEffectData::FMIAWaterSurfaceEffectData() {
    this->SurfaceType = SurfaceType_Default;
    this->ShallowFootStepParticle = NULL;
    this->DeepFootStepParticle = NULL;
    this->JumpParticle = NULL;
    this->IdleParticle = NULL;
}

