#include "MIAGA_Player_BackpackTake.h"

UMIAGA_Player_BackpackTake::UMIAGA_Player_BackpackTake() {
    this->bDisableFootIK = false;
    this->bWantUnequipHoldingItem = true;
    this->bWantEquipHoldingItem = true;
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->PlayMontage = NULL;
}

void UMIAGA_Player_BackpackTake::OnPlayMontageCompleted() {
}


