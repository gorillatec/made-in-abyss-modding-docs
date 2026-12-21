#include "MIAGA_RegRope_ActionBase.h"

UMIAGA_RegRope_ActionBase::UMIAGA_RegRope_ActionBase() {
    this->Montage1 = NULL;
    this->Montage2 = NULL;
    this->bNeedMoveTo = true;
    this->bAutoStartPhase = false;
    this->ApproachLocArrowType = EMIAKaginematsuArrowType::RopeTop;
    this->RefGimmick = NULL;
    this->RefHelper = NULL;
    this->RefPlayer = NULL;
    this->RefApproachLocArrow = NULL;
    this->PlayingMontage = NULL;
    this->CurrentPlayMontageTask = NULL;
}

void UMIAGA_RegRope_ActionBase::PhasePlayMontage_OnFailed() {
}

void UMIAGA_RegRope_ActionBase::PhasePlayMontage_OnCompleted() {
}

void UMIAGA_RegRope_ActionBase::PhasePlayMontage_OnAllCompleted() {
}

void UMIAGA_RegRope_ActionBase::PhaseMoveTo_OnFinished() {
}

void UMIAGA_RegRope_ActionBase::PhaseMoveTo_OnFailed() {
}

void UMIAGA_RegRope_ActionBase::PhaseMoveTo_OnAlmostArrived() {
}

void UMIAGA_RegRope_ActionBase::PhaseAIMoveTo_OnSuccessed(TEnumAsByte<EPathFollowingResult::Type> MovementResult) {
}

void UMIAGA_RegRope_ActionBase::PhaseAIMoveTo_OnFailed(TEnumAsByte<EPathFollowingResult::Type> MovementResult) {
}

void UMIAGA_RegRope_ActionBase::CharaFadeIn_OnFinished() {
}


