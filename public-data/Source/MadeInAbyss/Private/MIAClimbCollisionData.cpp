#include "MIAClimbCollisionData.h"

FMIAClimbCollisionData::FMIAClimbCollisionData() {
    this->CollisionActor = NULL;
    this->CollisionComp = NULL;
    this->Type = EMIAClimbCollisionType::ForceMantleUp;
}

