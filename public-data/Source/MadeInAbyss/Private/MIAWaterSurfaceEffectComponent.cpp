#include "MIAWaterSurfaceEffectComponent.h"

UMIAWaterSurfaceEffectComponent::UMIAWaterSurfaceEffectComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->EffectDataSet = NULL;
}

void UMIAWaterSurfaceEffectComponent::OnOwnerLanded(const FHitResult& Hit) {
}

void UMIAWaterSurfaceEffectComponent::OnOwnerJumped() {
}


