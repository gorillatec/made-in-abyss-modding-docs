#include "MIAFishingHookBase.h"
#include "Components/SceneComponent.h"
#include "Components/StaticMeshComponent.h"

AMIAFishingHookBase::AMIAFishingHookBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->RootComponent = CreateDefaultSubobject<USceneComponent>(TEXT("Root"));
    this->Root = (USceneComponent*)RootComponent;
    this->HookMeshComp = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("HookMeshComp"));
    this->BaitMeshComp = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("BaitMeshComp"));
    this->HookMeshComp->SetupAttachment(RootComponent);
    this->BaitMeshComp->SetupAttachment(HookMeshComp);
}


