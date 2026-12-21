#include "MIADroppedItemState.h"

FMIADroppedItemState::FMIADroppedItemState() {
    this->Rotation = FRotator::ZeroRotator;
    this->Location = FVector::ZeroVector;
    this->Index = 0;
    this->ItemId = 0;
    this->ElapsedTime = 0.00f;
}

