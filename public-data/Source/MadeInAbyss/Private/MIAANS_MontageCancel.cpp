#include "MIAANS_MontageCancel.h"

UMIAANS_MontageCancel::UMIAANS_MontageCancel() {
    this->BlendOutTime = 0.10f;
    this->bCancelByInAir = true;
    this->bCancelByMoving = true;
    this->bCancelByJump = true;
    this->bCancelByAttack = true;
    this->bCancelByLever = true;
    this->bCancelByCombo = true;
}


