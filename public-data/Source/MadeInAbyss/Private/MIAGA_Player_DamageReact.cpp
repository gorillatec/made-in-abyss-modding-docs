#include "MIAGA_Player_DamageReact.h"

UMIAGA_Player_DamageReact::UMIAGA_Player_DamageReact() {
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->bKeepButtonPressedR2 = true;
    this->PlayMontage = NULL;
}

void UMIAGA_Player_DamageReact::OnTick(float deltaTime) {
}

void UMIAGA_Player_DamageReact::OnPlayMontageFailed() {
}

void UMIAGA_Player_DamageReact::OnPlayMontageCompleted() {
}


