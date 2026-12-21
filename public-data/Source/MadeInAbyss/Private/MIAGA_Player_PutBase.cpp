#include "MIAGA_Player_PutBase.h"

UMIAGA_Player_PutBase::UMIAGA_Player_PutBase() {
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->bNotAllowEquip = true;
    this->SSizeMontage = NULL;
    this->MSizeMontage = NULL;
    this->TorchMontage = NULL;
    this->PlayMontage = NULL;
}

void UMIAGA_Player_PutBase::PutItem() {
}

void UMIAGA_Player_PutBase::OnPlayMontageCompleted() {
}


