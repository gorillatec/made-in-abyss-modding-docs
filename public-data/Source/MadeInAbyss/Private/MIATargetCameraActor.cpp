#include "MIATargetCameraActor.h"
#include "CineCameraComponent.h"
#include "Components/BillboardComponent.h"

AMIATargetCameraActor::AMIATargetCameraActor(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer.SetDefaultSubobjectClass<UCineCameraComponent>(TEXT("CameraComponent"))) {
    this->TargetIcon = CreateDefaultSubobject<UBillboardComponent>(TEXT("TargetIcon"));
    this->ArmLength = 200.00f;
    this->LocInterpSpeed = 1.00f;
    this->RotInterpSpeed = 1.00f;
    this->FOVInterpSpeed = 1.00f;
    this->ArmLengthInterpSpeed = 1.00f;
    this->bDrawDebugArmLine = true;
    this->bDrawDebugLinkLine = true;
    this->TargetIcon->SetupAttachment(RootComponent);
    const FProperty* p_CameraComponent = GetClass()->FindPropertyByName("CameraComponent");
    (*p_CameraComponent->ContainerPtrToValuePtr<UCameraComponent*>(this))->SetupAttachment(RootComponent);
}

UCineCameraComponent* AMIATargetCameraActor::GetCineCameraComponent() const {
    return NULL;
}


