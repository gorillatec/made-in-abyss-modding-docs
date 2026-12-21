#include "MIAFishingFloatBase.h"
#include "GameFramework/ProjectileMovementComponent.h"
#include "Components/SceneComponent.h"
#include "Components/SkeletalMeshComponent.h"
#include "Components/SphereComponent.h"

AMIAFishingFloatBase::AMIAFishingFloatBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->RootComponent = CreateDefaultSubobject<USceneComponent>(TEXT("Root"));
    this->Root = (USceneComponent*)RootComponent;
    this->FloatMesh = CreateDefaultSubobject<USkeletalMeshComponent>(TEXT("FloatMesh"));
    this->ProjectileMovement = CreateDefaultSubobject<UProjectileMovementComponent>(TEXT("ProjectileMovement"));
    this->CollisionComp = CreateDefaultSubobject<USphereComponent>(TEXT("Collision"));
    this->FloatMesh->SetupAttachment(RootComponent);
    this->CollisionComp->SetupAttachment(RootComponent);
}

void AMIAFishingFloatBase::StopFloatHook() {
}

void AMIAFishingFloatBase::Enabled(bool bEnable) {
}

void AMIAFishingFloatBase::Disabled(bool bDisable) {
}

void AMIAFishingFloatBase::CastFloatHook(const FVector& launchVec, float launchVel, float targetHeight) {
}




