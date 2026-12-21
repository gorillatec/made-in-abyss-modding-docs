#include "MIARopeSwingHelper.h"
#include "Components/CapsuleComponent.h"
#include "PhysicsEngine/PhysicsConstraintComponent.h"
#include "Components/SphereComponent.h"

AMIARopeSwingHelper::AMIARopeSwingHelper(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->RootComponent = CreateDefaultSubobject<USphereComponent>(TEXT("SphereComp"));
    this->SceneComponent = NULL;
    this->SphereComponent = (USphereComponent*)RootComponent;
    this->CapsuleComponent = CreateDefaultSubobject<UCapsuleComponent>(TEXT("CapsuleComp"));
    this->ConstraintComponent = CreateDefaultSubobject<UPhysicsConstraintComponent>(TEXT("PhysConstraintComp"));
    this->CapsuleComponent->SetupAttachment(ConstraintComponent);
    this->ConstraintComponent->SetupAttachment(RootComponent);
}

void AMIARopeSwingHelper::SetCapsuleWorldLocation(FVector NewLocation) {
}

void AMIARopeSwingHelper::AddCapsuleWorldOffset(FVector Offset) {
}


