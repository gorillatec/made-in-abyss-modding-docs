#include "MIAGA_Player_DamageKnockdown.h"

UMIAGA_Player_DamageKnockdown::UMIAGA_Player_DamageKnockdown() {
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->bKeepButtonPressedR2 = true;
    this->MidiumKnockdownDurationTime = 0.01f;
    this->LargeKnockdownDurationTime = 0.10f;
    this->ExLargeKnockdownDurationTime = 0.20f;
    this->PlayingMontage = NULL;
    this->CurrentTask = NULL;
}

void UMIAGA_Player_DamageKnockdown::OnTick(float deltaTime) {
}

void UMIAGA_Player_DamageKnockdown::OnPlayMontageCompleted() {
}

void UMIAGA_Player_DamageKnockdown::OnExpiredDelay() {
}


