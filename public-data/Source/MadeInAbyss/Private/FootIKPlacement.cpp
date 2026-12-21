#include "FootIKPlacement.h"

FFootIKPlacement::FFootIKPlacement() {
    this->Rotation = FRotator::ZeroRotator;
    this->JointLoc = FVector::ZeroVector;
    this->EffectorPos = 0.00f;
}

