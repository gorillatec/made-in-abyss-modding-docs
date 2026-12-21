#include "MIAPlayerForwardChargeInfo.h"

FMIAPlayerForwardChargeInfo::FMIAPlayerForwardChargeInfo() {
    this->TargetLoc = FVector::ZeroVector;
    this->ModTargetLoc = FVector::ZeroVector;
    this->EnemyLoc = FVector::ZeroVector;
    this->bValid = false;
    this->bNeedCharge = false;
    this->bIsInAttackRange = false;
    this->Distance = 0.00f;
}

