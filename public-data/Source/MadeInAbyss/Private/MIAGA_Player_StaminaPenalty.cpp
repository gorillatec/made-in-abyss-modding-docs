#include "MIAGA_Player_StaminaPenalty.h"

UMIAGA_Player_StaminaPenalty::UMIAGA_Player_StaminaPenalty() {
    this->bWantUnequipHoldingItem = true;
    this->bWantEquipHoldingItem = true;
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->ParticleTemplate = NULL;
    this->PenaltyWaitTime = 8.50f;
    this->SpawnedParticle = NULL;
    this->SpawnedParticleSystemActor = NULL;
    this->PenaltyWaitTask = NULL;
}

void UMIAGA_Player_StaminaPenalty::OnTick(float deltaTime) {
}

void UMIAGA_Player_StaminaPenalty::OnExpiredWaitTime() {
}


