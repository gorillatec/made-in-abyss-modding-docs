#include "MIAProjectileAoEBase.h"
#include "Components/SphereComponent.h"

AMIAProjectileAoEBase::AMIAProjectileAoEBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->RootComponent = CreateDefaultSubobject<USphereComponent>(TEXT("SphereComp"));
    this->Tags.AddDefaulted(1);
    this->SphereComponent = (USphereComponent*)RootComponent;
    this->particle = NULL;
    this->StartRadius = 25.00f;
    this->EndRadius = 300.00f;
    this->DurationTime = 0.25f;
    this->SoundAsset = NULL;
}


UAudioComponent* AMIAProjectileAoEBase::PlaySe(int32 SeId, FVector Location, bool bUseActorLocation) {
    return NULL;
}

void AMIAProjectileAoEBase::OnComponentBeginOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult) {
}

void AMIAProjectileAoEBase::Enabled(bool bEnable) {
}

void AMIAProjectileAoEBase::Disabled(bool bDisable) {
}


