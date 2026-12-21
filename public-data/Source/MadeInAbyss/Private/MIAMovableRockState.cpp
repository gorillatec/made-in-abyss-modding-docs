#include "MIAMovableRockState.h"

FMIAMovableRockState::FMIAMovableRockState() {
    this->MeshRotation = FRotator::ZeroRotator;
    this->MeshLocation = FVector::ZeroVector;
    this->Location = FVector::ZeroVector;
    this->Index = 0;
    this->RockState = 0;
}

