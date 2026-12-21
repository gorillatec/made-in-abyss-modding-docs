#include "MIAGA_SeekerBase.h"

UMIAGA_SeekerBase::UMIAGA_SeekerBase() {
    this->RefSeeker = NULL;
}

bool UMIAGA_SeekerBase::IsValidTarget(AActor* Target) const {
    return false;
}


