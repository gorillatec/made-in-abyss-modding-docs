#include "MIAGA_Player_JumpLoop.h"

UMIAGA_Player_JumpLoop::UMIAGA_Player_JumpLoop() {
    this->PlayMontage = NULL;
    this->bFatalFallCheck = true;
}

void UMIAGA_Player_JumpLoop::OnTick(float deltaTime) {
}

void UMIAGA_Player_JumpLoop::OnPlayMontageCompleted() {
}


