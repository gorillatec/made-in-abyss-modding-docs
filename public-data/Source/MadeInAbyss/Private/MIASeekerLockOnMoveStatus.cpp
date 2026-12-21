#include "MIASeekerLockOnMoveStatus.h"

FMIASeekerLockOnMoveStatus::FMIASeekerLockOnMoveStatus() {
    this->Type = EMIALockOnMoveType::Forward;
    this->bInputLever = false;
    this->bLockOn = false;
    this->bJumpDodge = false;
}

