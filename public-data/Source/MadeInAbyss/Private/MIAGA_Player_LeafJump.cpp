#include "MIAGA_Player_LeafJump.h"

UMIAGA_Player_LeafJump::UMIAGA_Player_LeafJump() {
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->RefGimmick = NULL;
    this->PlayMontageJumpStart = NULL;
    this->PlayMontageJumpLoop = NULL;
    this->PlayMontageJumpEnd = NULL;
    this->JumpPathSpline = NULL;
    this->AbyssCurseModifier = 1.00f;
    this->PlayingMontage = NULL;
    this->CurrentTask = NULL;
}

void UMIAGA_Player_LeafJump::OnTick(float deltaTime) {
}

void UMIAGA_Player_LeafJump::OnPlayMontageCompleted() {
}


