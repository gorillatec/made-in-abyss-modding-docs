#include "AIComboInfo.h"

FAIComboInfo::FAIComboInfo() {
    this->TargetLoc = FVector::ZeroVector;
    this->ModTargetLoc = FVector::ZeroVector;
    this->ComboCount = 0;
    this->bNeedCharge = false;
}

