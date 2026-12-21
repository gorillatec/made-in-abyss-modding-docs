#include "MIAGA_Player_DebuffBase.h"

UMIAGA_Player_DebuffBase::UMIAGA_Player_DebuffBase() {
    this->bDisableFootIK = false;
    this->ParticleTemplate = NULL;
    this->SocketName = TEXT("Base");
    this->DurationTime = 30.00f;
    this->ParticleSpawnDelayTime = 0.00f;
    this->SpawnedParticle = NULL;
}

void UMIAGA_Player_DebuffBase::OnTick(float deltaTime) {
}

void UMIAGA_Player_DebuffBase::OnExpiredDelayTime() {
}


