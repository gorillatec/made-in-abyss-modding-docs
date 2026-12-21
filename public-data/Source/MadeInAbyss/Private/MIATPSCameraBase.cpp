#include "MIATPSCameraBase.h"
#include "Components/ArrowComponent.h"
#include "Camera/CameraComponent.h"
#include "Components/SplineComponent.h"
#include "MIASpringArmComponent.h"

AMIATPSCameraBase::AMIATPSCameraBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->RootComponent = CreateDefaultSubobject<UArrowComponent>(TEXT("ArrowComponent"));
    this->ArrowComponent = (UArrowComponent*)RootComponent;
    this->SpringArmComponent = CreateDefaultSubobject<UMIASpringArmComponent>(TEXT("SpringArmComponent"));
    this->CameraComponent = CreateDefaultSubobject<UCameraComponent>(TEXT("CameraComponent"));
    this->SplineComponent = CreateDefaultSubobject<USplineComponent>(TEXT("SplineComponent"));
    this->DelayParamSet = NULL;
    this->ClimbingStartInterpTime = 0.80f;
    this->CameraComponent->SetupAttachment(SpringArmComponent);
    this->SplineComponent->SetupAttachment(RootComponent);
    this->SpringArmComponent->SetupAttachment(RootComponent);
}

void AMIATPSCameraBase::OnUnPossessed(APawn* possessedPawn) {
}

void AMIATPSCameraBase::OnStateStart(FGameplayTagContainer inTags, FGameplayTagContainer inAddedTags) {
}

void AMIATPSCameraBase::OnStateLockOn_Start() {
}

void AMIATPSCameraBase::OnStateLockOn_End() {
}

void AMIATPSCameraBase::OnStateEnd(FGameplayTagContainer inTags, FGameplayTagContainer inRemovedTags) {
}

void AMIATPSCameraBase::OnStateAimingOrThrowing_Start() {
}

void AMIATPSCameraBase::OnStateAimingOrThrowing_End() {
}

void AMIATPSCameraBase::OnPossessed(APawn* newPawn) {
}

void AMIATPSCameraBase::OnPlayClimbMantleDownMontage() {
}

void AMIATPSCameraBase::OnClimbingStart() {
}








