#include "MIASpringArmComponent.h"

UMIASpringArmComponent::UMIASpringArmComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bUseSplinePath = true;
    this->bUseCameraDelay = true;
    this->SplinePath = NULL;
    this->SplinePathBlendWeight = 1.00f;
}

void UMIASpringArmComponent::SetupSplinePath(USplineComponent* Spline) {
}


