#include "MIAGA_Player_MantleMove.h"

UMIAGA_Player_MantleMove::UMIAGA_Player_MantleMove() {
    this->bWantEquipHoldingItem = true;
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->Step50Montage = NULL;
    this->Step70Montage = NULL;
    this->Step100Montage = NULL;
    this->Play_SlotA_Montage = NULL;
    this->Play_SlotB_Montage = NULL;
}

void UMIAGA_Player_MantleMove::Internal_OnTick(float deltaTime) {
}


