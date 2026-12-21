#include "MIAHoldingItem_LightBallBase.h"
#include "Components/PointLightComponent.h"

AMIAHoldingItem_LightBallBase::AMIAHoldingItem_LightBallBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->PointLightComponent = CreateDefaultSubobject<UPointLightComponent>(TEXT("PointLight"));
    this->PointLightComponent->SetupAttachment(RootComponent);
}


