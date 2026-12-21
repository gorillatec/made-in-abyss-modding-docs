#include "MIAHoldingItem_GasBallBase.h"

AMIAHoldingItem_GasBallBase::AMIAHoldingItem_GasBallBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->ParticleTemplate = NULL;
    this->RefAudioComp = NULL;
    this->SpawnedParticle = NULL;
}

void AMIAHoldingItem_GasBallBase::ReattachParticle() {
}

void AMIAHoldingItem_GasBallBase::OnParticleFinished(UParticleSystemComponent* particle) {
}

void AMIAHoldingItem_GasBallBase::OnChangedVisibilityParts(EMIAPartsMeshVisibilityPartsType Type, bool onoff) {
}




