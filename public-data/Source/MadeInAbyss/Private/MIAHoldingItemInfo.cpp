#include "MIAHoldingItemInfo.h"

FMIAHoldingItemInfo::FMIAHoldingItemInfo() {
    this->AttachOffsetRotation = FRotator::ZeroRotator;
    this->AttachOffsetLocation = FVector::ZeroVector;
    this->ItemId = 0;
    this->bAttachDetach = false;
    this->bInitialHide = false;
}

