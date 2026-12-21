#include "MIAGA_Player_LeapOffBase.h"

UMIAGA_Player_LeapOffBase::UMIAGA_Player_LeapOffBase() {
    this->bDisableMove = true;
    this->InterpMoveTime = 0.30f;
    this->InterpMoveOffsetY = 30.00f;
    this->PlayMontage = NULL;
}

void UMIAGA_Player_LeapOffBase::OnTick(float deltaTime) {
}

void UMIAGA_Player_LeapOffBase::OnPlayMontageCompleted() {
}


