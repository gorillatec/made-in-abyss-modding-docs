#include "MIARegRope.h"
#include "Components/SceneComponent.h"
#include "Components/SkeletalMeshComponent.h"
#include "MIACableComponent.h"

AMIARegRope::AMIARegRope(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->IdleMoveBS = NULL;
    this->ArmMeshPivot = CreateDefaultSubobject<USceneComponent>(TEXT("ArmMeshPivot"));
    this->ArmMesh = CreateDefaultSubobject<USkeletalMeshComponent>(TEXT("ArmMesh"));
    this->Wire = CreateDefaultSubobject<UMIACableComponent>(TEXT("Wire"));
    this->PerWireMaterialLength = 30.00f;
    this->ArmMeshPivot->SetupAttachment(RootComponent);
    this->ArmMesh->SetupAttachment(ArmMeshPivot);
    this->Wire->SetupAttachment(ArmMesh);
}


