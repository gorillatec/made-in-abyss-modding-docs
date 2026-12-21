#include "MIAGA_Player_ThrowingItemBase.h"

UMIAGA_Player_ThrowingItemBase::UMIAGA_Player_ThrowingItemBase() {
    this->bDisableFootIK = false;
    this->bForceCloseRingMenu = true;
    this->bNotAllowEquip = true;
    this->bViewingMode = false;
    this->GrenadeArc = 0.60f;
    this->RefWeapon = NULL;
    this->PlayMontageIdle = NULL;
    this->PlayMontageShot = NULL;
    this->PlayingMontage = NULL;
    this->CurrentTask = NULL;
}

void UMIAGA_Player_ThrowingItemBase::OnTick(float deltaTime) {
}

void UMIAGA_Player_ThrowingItemBase::OnPlayMontageCompleted() {
}


