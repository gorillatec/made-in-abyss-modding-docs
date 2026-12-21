#include "MIAAnimInstanceBase.h"

UMIAAnimInstanceBase::UMIAAnimInstanceBase() {
    this->bUseLookAt = false;
    this->LookAtTargetActor = NULL;
    this->LookAtEyeMod = 5.00f;
    this->LookAtAlpha = 0.00f;
    this->LookAtAlphaForNeck = 1.00f;
    this->LookAtClampOutside = 10.00f;
    this->LookAtClampInside = 10.00f;
    this->CurrentLookAtAlpha = 0.00f;
    this->CurrentLookAtAlphaForNeck = 1.00f;
    this->CurrentLookAtClampForEyeL = 10.00f;
    this->CurrentLookAtClampForEyeR = 10.00f;
    this->LookAtDistance = 200.00f;
    this->LookAtSocketName = TEXT("base-Neck");
    this->bEnableLookAtTargetLocation = false;
    this->LookAtInterpSpeed = 5.00f;
}

void UMIAAnimInstanceBase::SetCurrentLookAtAlphaForNeck(const float InAlpha) {
}


