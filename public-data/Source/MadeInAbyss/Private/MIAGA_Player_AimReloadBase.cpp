#include "MIAGA_Player_AimReloadBase.h"

UMIAGA_Player_AimReloadBase::UMIAGA_Player_AimReloadBase() {
    this->bDisableFootIK = false;
    this->RefWeapon = NULL;
    this->NormalReloadMontage = NULL;
    this->AimingReloadMontage = NULL;
    this->PlayMontage = NULL;
    this->bChangeBullet = false;
    this->NewBulletId = -1;
    this->PrevBulletId = -1;
}

void UMIAGA_Player_AimReloadBase::OnPlayMontageCompleted() {
}


