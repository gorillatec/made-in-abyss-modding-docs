#include "MIAHoldingItemPutInfo.h"

FMIAHoldingItemPutInfo::FMIAHoldingItemPutInfo() {
    this->PutOffsetRotation = FRotator::ZeroRotator;
    this->PutOffsetLocation = FVector::ZeroVector;
    this->PutGimmickClass = NULL;
    this->PutGimmickRadius = 0.00f;
}

