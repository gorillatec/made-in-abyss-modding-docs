#include "MIAHitCollision.h"

FMIAHitCollision::FMIAHitCollision() {
    this->PrevLocation = FVector::ZeroVector;
    this->Collision = NULL;
    this->Group = EMIAAttackCollisionGroup::Group0;
}

