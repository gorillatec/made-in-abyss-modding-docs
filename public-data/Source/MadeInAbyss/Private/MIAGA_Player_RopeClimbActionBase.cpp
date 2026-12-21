#include "MIAGA_Player_RopeClimbActionBase.h"

UMIAGA_Player_RopeClimbActionBase::UMIAGA_Player_RopeClimbActionBase() {
    this->bWantUnequipHoldingItem = true;
    this->bWantEquipHoldingItem = true;
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->bUseAnimPlayRate = false;
    this->bNeedMoveTo = true;
    this->bMoveToRotationOnly = false;
    this->bAllowAlmostArrived = true;
    this->ApproachLocArrowType = EMIAKaginematsuArrowType::RopeTop;
    this->RopeMontageType = EMIAPlayerRopeMontageType::StartTop;
    this->NextGAClass = NULL;
    this->RefGimmick = NULL;
    this->PlayMontage = NULL;
}

void UMIAGA_Player_RopeClimbActionBase::OnPlayMontageFailed() {
}

void UMIAGA_Player_RopeClimbActionBase::OnPlayMontageCompleted() {
}

void UMIAGA_Player_RopeClimbActionBase::OnMoveToFinished() {
}

void UMIAGA_Player_RopeClimbActionBase::OnMoveToFailed() {
}

void UMIAGA_Player_RopeClimbActionBase::OnMoveToAlmostArrived() {
}


