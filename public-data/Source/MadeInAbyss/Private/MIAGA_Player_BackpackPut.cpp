#include "MIAGA_Player_BackpackPut.h"

UMIAGA_Player_BackpackPut::UMIAGA_Player_BackpackPut() {
    this->bDisableFootIK = false;
    this->bWantUnequipHoldingItem = true;
    this->bWantEquipHoldingItem = true;
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->PlayMontage = NULL;
}

void UMIAGA_Player_BackpackPut::OnPlayMontageCompleted() {
}


