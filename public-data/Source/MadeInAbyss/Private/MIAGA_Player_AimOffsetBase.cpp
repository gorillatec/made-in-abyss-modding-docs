#include "MIAGA_Player_AimOffsetBase.h"

UMIAGA_Player_AimOffsetBase::UMIAGA_Player_AimOffsetBase() {
    this->bNotAllowEquip = false;
    this->bAimDownSight = false;
    this->FireMontage = NULL;
    this->LookBackWaitTime = 0.25f;
    this->YawScale = 1.00f;
    this->PitchScale = 1.00f;
    this->LimitYaw = 80.00f;
    this->PlayMontage = NULL;
}

void UMIAGA_Player_AimOffsetBase::OnTick(float deltaTime) {
}

void UMIAGA_Player_AimOffsetBase::OnPlayMontageCompleted() {
}

void UMIAGA_Player_AimOffsetBase::OnExpiredWaitTime() {
}

void UMIAGA_Player_AimOffsetBase::OnAimEnd() {
}


