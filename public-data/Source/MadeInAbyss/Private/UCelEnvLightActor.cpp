#include "UCelEnvLightActor.h"
#include "Components/SphereComponent.h"

AUCelEnvLightActor::AUCelEnvLightActor(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->RootComponent = CreateDefaultSubobject<USphereComponent>(TEXT("USphereComponent"));
    this->Radius = 100.00f;
    this->Intensity = 1.00f;
    this->Visiblity = true;
}


