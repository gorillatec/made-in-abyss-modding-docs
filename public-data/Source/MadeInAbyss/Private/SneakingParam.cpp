#include "SneakingParam.h"

FSneakingParam::FSneakingParam() {
    this->bSmokeCandle = false;
    this->bCrouching = false;
    this->bStopByFood = false;
    this->bStopByLight = false;
    this->CrouchingInvalidRadius = 0.00f;
    this->CrouchingInvalidOffset = 0.00f;
    this->FoodSensingDistance = 0.00f;
    this->FoodTerritoryOffset = 0.00f;
    this->ObsessedCount = 0;
    this->BiologicalCaste = 0;
    this->LostSightTime = 0.00f;
    this->FoodIgnoringTime = 0.00f;
    this->bShowSneakingMark = false;
}

