#include "MIAANS_Move.h"

UMIAANS_Move::UMIAANS_Move() {
    this->MoveDistance = 0.00f;
    this->EasingFunc = EEasingFunc::CircularOut;
    this->bInAir = false;
    this->MaxWalkSpeed = 500.00f;
    this->MaxWalkAcceleration = 2048.00f;
    this->SpaceConvertType = EMIAMoveNotifySpaceConvertType::Local;
}


