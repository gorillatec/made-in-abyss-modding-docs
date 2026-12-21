#include "MIAGA_Player_EnemyWatchingBase.h"

UMIAGA_Player_EnemyWatchingBase::UMIAGA_Player_EnemyWatchingBase() {
    this->bForceCloseRingMenu = true;
    this->bEndAbilityWhenClosedRingMenu = true;
    this->bNotAllowEquip = true;
    this->RefFieldScope = NULL;
    this->RefCamera = NULL;
    this->KeyRepeatWaitFirst = 0.50f;
    this->KeyRepeatWaitSecond = 0.10f;
    this->ZoomStep = 0.10f;
    this->ZoomInterpSpeed = 20.00f;
    this->RecognitionDistStep = 100.00f;
    this->AnalysisDurationTime = 1.00f;
    this->RegressRate = 0.50f;
    this->OutsideCameraThreshold = 13.00f;
    this->RStickCorrectScale = 0.30f;
    this->ViewScale = 1.00f;
    this->IntViewScale = 1;
    this->ZoomSE = NULL;
    this->AnalyzingSE = NULL;
}

void UMIAGA_Player_EnemyWatchingBase::OnTick(float deltaTime) {
}

void UMIAGA_Player_EnemyWatchingBase::OnExpiredDelayTime() {
}



