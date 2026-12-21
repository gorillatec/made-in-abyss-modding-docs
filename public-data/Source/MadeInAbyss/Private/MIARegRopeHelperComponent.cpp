#include "MIARegRopeHelperComponent.h"

UMIARegRopeHelperComponent::UMIARegRopeHelperComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->WireWidth = 1.50f;
    this->WireNumSides = 8;
    this->WireSolverIterations = 4;
    this->PerWireMaterialLength = 30.00f;
    this->LoadedRegRopeSet = NULL;
    this->SpawnedArmMesh = NULL;
    this->SpawnedWire = NULL;
    this->BackupBlendSpace = NULL;
}

void UMIARegRopeHelperComponent::StartRegRope(AActor* Gimmick) {
}

void UMIARegRopeHelperComponent::EndRegRope() {
}


