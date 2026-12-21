#include "MIAANS_Seeker_LyingPosCorrection.h"

UMIAANS_Seeker_LyingPosCorrection::UMIAANS_Seeker_LyingPosCorrection() {
    this->UpdateAttitudeMode = EMIAANS_LyingPosCorrection_UpdateAttitudeMode::None;
    this->AttitudeBlendIn = 0.00f;
    this->AttitudeBlendOut = 0.00f;
}


