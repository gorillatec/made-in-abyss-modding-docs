#include "MIAAIHumanWeaponSet.h"

UMIAAIHumanWeaponSet::UMIAAIHumanWeaponSet() {
    this->EquipedIdleWalkRun = NULL;
    this->AimedIdleWalkRun = NULL;
    this->EvadeMontages.AddDefaulted(4);
    this->FallMontages = NULL;
    this->LandMontages = NULL;
}


