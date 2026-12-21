#include "MIAHoldingItem_HakenBase.h"
#include "Components/ChildActorComponent.h"

AMIAHoldingItem_HakenBase::AMIAHoldingItem_HakenBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->HakenActorComponent = CreateDefaultSubobject<UChildActorComponent>(TEXT("HakenActor"));
    this->HoldHakenMesh = NULL;
    this->InstallHakenMesh = NULL;
    this->HakenActorComponent->SetupAttachment(RootComponent);
}


