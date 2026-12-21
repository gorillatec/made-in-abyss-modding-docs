#include "MIAProjectileTrajectoryComponent.h"

UMIAProjectileTrajectoryComponent::UMIAProjectileTrajectoryComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->SplineComponent = NULL;
    this->MaxArraySize = 32;
    this->Mesh = NULL;
    this->SplineMeshMaterial = NULL;
}

void UMIAProjectileTrajectoryComponent::SetPoints(const TArray<FVector>& Points, float MaxRange) {
}


