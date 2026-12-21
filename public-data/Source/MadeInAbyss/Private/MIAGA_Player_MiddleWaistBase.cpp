#include "MIAGA_Player_MiddleWaistBase.h"

UMIAGA_Player_MiddleWaistBase::UMIAGA_Player_MiddleWaistBase() {
    this->StateType = EMIASeekerMiddleWaistStateType::Start;
    this->PlayMontage = NULL;
}

void UMIAGA_Player_MiddleWaistBase::OnPlayMontageFailed() {
}

void UMIAGA_Player_MiddleWaistBase::OnPlayMontageCompleted() {
}


