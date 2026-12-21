#include "MIADamageTypeBase.h"

UMIADamageTypeBase::UMIADamageTypeBase() {
    this->bScaleMomentumByMass = false;
    this->bDoT = false;
    this->bCurse = false;
    this->bFatigue = false;
    this->bArmInjury = false;
    this->bFootInjury = false;
    this->bBluePoison = false;
    this->bRedPoison = false;
    this->bTamaPoison = false;
    this->bNumbness = false;
    this->bFall = false;
    this->bPhysiology = false;
    this->bWeak = false;
    this->bCritical = false;
    this->bQTE = false;
    this->bOzenCatchPC = false;
    this->bOzenThrewPC = false;
}


