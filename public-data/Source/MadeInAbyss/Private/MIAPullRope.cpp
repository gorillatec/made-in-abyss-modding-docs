#include "MIAPullRope.h"
#include "Components/SceneComponent.h"
#include "Components/SkeletalMeshComponent.h"
#include "Components/SplineComponent.h"

AMIAPullRope::AMIAPullRope(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->RootComponent = CreateDefaultSubobject<USceneComponent>(TEXT("SceneComp"));
    this->SceneComp = (USceneComponent*)RootComponent;
    this->FormMesh = CreateDefaultSubobject<USkeletalMeshComponent>(TEXT("FormMesh"));
    this->SplinePath = CreateDefaultSubobject<USplineComponent>(TEXT("SplinePath"));
    this->Mesh = NULL;
    this->SplineMeshMaterial = NULL;
    this->SplineMeshSegmentNum = 50;
    this->FormMesh->SetupAttachment(RootComponent);
    this->SplinePath->SetupAttachment(RootComponent);
}

float AMIAPullRope::UpdateSplineMeshes(const FVector& tailPos) {
    return 0.0f;
}

void AMIAPullRope::StoreRope(const FVector& tailPos) {
}

void AMIAPullRope::Stop() {
}

void AMIAPullRope::Start(const FVector& tailPos) {
}

bool AMIAPullRope::IsBusy() const {
    return false;
}

void AMIAPullRope::Initialize(ACharacter* ownerChara) {
}

void AMIAPullRope::Enabled(bool bEnable) {
}

void AMIAPullRope::Disabled(bool bDisable) {
}


