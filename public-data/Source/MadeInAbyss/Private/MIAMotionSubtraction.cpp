#include "MIAMotionSubtraction.h"

FMIAMotionSubtraction::FMIAMotionSubtraction() {
    this->Motion = ESubtractionMotionKind::SBM_Wait;
    this->bIsTriggered = false;
    this->Value = 0.00f;
    this->BaseValue = 0.00f;
}

