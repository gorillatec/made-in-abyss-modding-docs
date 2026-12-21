#include "MIAGA_Player_HakenSet.h"

UMIAGA_Player_HakenSet::UMIAGA_Player_HakenSet() {
    this->bDisableFootIK = false;
    this->bWantUnequipHoldingItem = true;
    this->bWantEquipHoldingItem = true;
    this->bWantRestoreOthersItem = true;
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->bNotAllowEquip = true;
    this->RefGimmick = NULL;
    this->PlayMontage = NULL;
    this->NormalHakenSetMontage = NULL;
    this->HakenSetLocArrow = NULL;
    this->bInterrupted = false;
}

void UMIAGA_Player_HakenSet::OnPlayMontageCompleted() {
}

void UMIAGA_Player_HakenSet::OnMoveToFinished() {
}

void UMIAGA_Player_HakenSet::OnMoveToFailed() {
}


