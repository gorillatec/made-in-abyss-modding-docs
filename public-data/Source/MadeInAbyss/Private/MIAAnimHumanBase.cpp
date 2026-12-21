#include "MIAAnimHumanBase.h"

UMIAAnimHumanBase::UMIAAnimHumanBase() {
    this->bUseLookAt = true;
    this->IsInAir = false;
    this->IsMoving = false;
    this->Speed = 0.00f;
    this->SpeedInterpSpeed = 16.00f;
    this->OwningCharacter = NULL;
}


