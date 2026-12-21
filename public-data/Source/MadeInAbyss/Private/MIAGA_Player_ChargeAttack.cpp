#include "MIAGA_Player_ChargeAttack.h"

UMIAGA_Player_ChargeAttack::UMIAGA_Player_ChargeAttack() {
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->bNotAllowEquip = true;
    this->bSatietyCheck = true;
    this->ChargingMontage = NULL;
    this->FullChargedMontage = NULL;
    this->CrntMontage = NULL;
    this->RefAnimInst = NULL;
}

void UMIAGA_Player_ChargeAttack::OnTick(float deltaTime) {
}


