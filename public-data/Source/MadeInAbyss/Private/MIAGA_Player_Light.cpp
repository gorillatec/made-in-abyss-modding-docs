#include "MIAGA_Player_Light.h"

UMIAGA_Player_Light::UMIAGA_Player_Light() {
    this->bWantUnequipHoldingItem = true;
    this->bWantEquipHoldingItem = true;
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->PlayMontage = NULL;
}

void UMIAGA_Player_Light::OnPlayMontageCompleted() {
}


