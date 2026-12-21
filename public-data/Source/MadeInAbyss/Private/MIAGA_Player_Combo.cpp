#include "MIAGA_Player_Combo.h"

UMIAGA_Player_Combo::UMIAGA_Player_Combo() {
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->bNotAllowEquip = true;
    this->bSatietyCheck = true;
    this->PlayMontage = NULL;
    this->bEndForwardCharge = false;
    this->bAcceptingCombo = false;
    this->ForwardChargeGoalTolerance = 5.00f;
}

void UMIAGA_Player_Combo::OnWeaponBroken() {
}

void UMIAGA_Player_Combo::OnTick(float deltaTime) {
}

void UMIAGA_Player_Combo::OnPlayMontageInterrupted() {
}

void UMIAGA_Player_Combo::OnPlayMontageFailed() {
}

void UMIAGA_Player_Combo::OnPlayMontageCompleted() {
}

void UMIAGA_Player_Combo::OnPlayMontageBlendOut() {
}


