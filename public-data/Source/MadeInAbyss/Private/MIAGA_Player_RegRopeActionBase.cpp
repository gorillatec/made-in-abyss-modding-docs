#include "MIAGA_Player_RegRopeActionBase.h"

UMIAGA_Player_RegRopeActionBase::UMIAGA_Player_RegRopeActionBase() {
    this->bWantUnequipHoldingItem = true;
    this->bWantEquipHoldingItem = true;
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->Montage1 = NULL;
    this->Montage2 = NULL;
    this->bNeedMoveTo = true;
    this->ApproachLocArrowType = EMIAKaginematsuArrowType::RopeTop;
    this->RefGimmick = NULL;
    this->RefApproachLocArrow = NULL;
    this->PlayingMontage = NULL;
    this->CurrentPlayMontageTask = NULL;
    this->RefReg = NULL;
    this->RefRegRopeHelper = NULL;
}

void UMIAGA_Player_RegRopeActionBase::PhasePlayMontage_OnFailed() {
}

void UMIAGA_Player_RegRopeActionBase::PhasePlayMontage_OnCompleted() {
}

void UMIAGA_Player_RegRopeActionBase::PhasePlayMontage_OnAllCompleted() {
}

void UMIAGA_Player_RegRopeActionBase::PhaseMoveTo_OnFinished() {
}

void UMIAGA_Player_RegRopeActionBase::PhaseMoveTo_OnFailed() {
}

void UMIAGA_Player_RegRopeActionBase::PhaseMoveTo_OnAlmostArrived() {
}

void UMIAGA_Player_RegRopeActionBase::CharaFadeIn_OnFinished() {
}


