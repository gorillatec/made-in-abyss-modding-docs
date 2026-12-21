#include "MIAGA_Player_AbyssCurseWarning.h"

UMIAGA_Player_AbyssCurseWarning::UMIAGA_Player_AbyssCurseWarning() {
    this->bDisableFootIK = false;
    this->ParticleTemplate = NULL;
    this->IntensityRateMin = 0.70f;
    this->IntensityRateMax = 0.90f;
    this->SpawnedParticle = NULL;
    this->SpawnedParticleSystemActor = NULL;
}

void UMIAGA_Player_AbyssCurseWarning::OnTick(float deltaTime) {
}


