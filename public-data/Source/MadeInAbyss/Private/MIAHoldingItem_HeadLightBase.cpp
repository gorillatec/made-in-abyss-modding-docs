#include "MIAHoldingItem_HeadLightBase.h"

AMIAHoldingItem_HeadLightBase::AMIAHoldingItem_HeadLightBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->SpotLightLimitAngleMin = -45.00f;
    this->SpotLightLimitAngleMax = 45.00f;
    this->RefSpotLightNormal = NULL;
    this->RefSpotLightClimbing = NULL;
    this->RefPointLight = NULL;
    this->RefUCelEnvLightActor = NULL;
}

void AMIAHoldingItem_HeadLightBase::OnStateClimbing_Start() {
}

void AMIAHoldingItem_HeadLightBase::OnStateClimbing_End() {
}




