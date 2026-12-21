#include "MIAGA_Player_AbyssCursing_NauseaAndVomitBase.h"

UMIAGA_Player_AbyssCursing_NauseaAndVomitBase::UMIAGA_Player_AbyssCursing_NauseaAndVomitBase() {
    this->bWantUnequipHoldingItem = true;
    this->bWantEquipHoldingItem = true;
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->NormalMontage = NULL;
    this->ClimbingMontage = NULL;
    this->RopingMontage = NULL;
    this->RopingAirMontage = NULL;
    this->RegRopeMontage = NULL;
    this->PlayMontage = NULL;
}

void UMIAGA_Player_AbyssCursing_NauseaAndVomitBase::OnPlayMontageCompleted() {
}


