#include "UCelSceneLightActor.h"
#include "Components/SphereComponent.h"

AUCelSceneLightActor::AUCelSceneLightActor(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->RootComponent = CreateDefaultSubobject<USphereComponent>(TEXT("USphereComponent"));
    this->Priority = 0.00f;
    this->ScalePer = 1.00f;
}


