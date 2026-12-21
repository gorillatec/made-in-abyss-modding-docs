#include "MIAGA_Player_CliffStaggerBack.h"

UMIAGA_Player_CliffStaggerBack::UMIAGA_Player_CliffStaggerBack() {
    this->bWantUnequipHoldingItem = true;
    this->bDisableMove = true;
    this->RefCliffStaggerBackComponent = NULL;
    this->PlayMontage = NULL;
}

void UMIAGA_Player_CliffStaggerBack::OnTick(float deltaTime) {
}

void UMIAGA_Player_CliffStaggerBack::OnPlayMontageCompleted() {
}


