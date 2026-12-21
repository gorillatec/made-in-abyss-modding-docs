#include "MIAFishingArea.h"
#include "Components/BillboardComponent.h"
#include "Components/SceneComponent.h"
#include "Components/SplineComponent.h"

AMIAFishingArea::AMIAFishingArea(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->RootComponent = CreateDefaultSubobject<USceneComponent>(TEXT("SceneComp"));
    this->SceneComp = (USceneComponent*)RootComponent;
    this->AreaSpline = CreateDefaultSubobject<USplineComponent>(TEXT("AreaSpline"));
    this->CastPointHandle = CreateDefaultSubobject<USceneComponent>(TEXT("CastPointHandle"));
    this->CastPointDistance = 250.00f;
    this->FilletPointDistance = 100.00f;
    this->bSwapCastFillet = false;
    this->CastPointSubDivideNum = 1;
    this->FilletPointSubDivideNum = 1;
    this->CollisionSubDivideNum = 2;
    this->FishingAreaIcon = CreateDefaultSubobject<UBillboardComponent>(TEXT("FishingAreaIcon"));
    this->CastPointIcon = CreateDefaultSubobject<UBillboardComponent>(TEXT("CastPointIcon"));
    this->FilletPointIcon = CreateDefaultSubobject<UBillboardComponent>(TEXT("FilletPointIcon"));
    this->InnerMesh = NULL;
    this->OuterMesh = NULL;
    this->CastPointSpline = CreateDefaultSubobject<USplineComponent>(TEXT("CastPointSpline"));
    this->FilletPointSpline = CreateDefaultSubobject<USplineComponent>(TEXT("FilletPointSpline"));
    this->bDirty = true;
    // The dump used the address of the pointer property as a component.
    this->FilletPointIcon->SetupAttachment(FilletPointSpline);
    this->CastPointSpline->SetupAttachment(CastPointHandle);
    this->FilletPointSpline->SetupAttachment(RootComponent);
    this->AreaSpline->SetupAttachment(RootComponent);
    this->CastPointHandle->SetupAttachment(RootComponent);
    this->FishingAreaIcon->SetupAttachment(RootComponent);
    this->CastPointIcon->SetupAttachment(CastPointHandle);
}

void AMIAFishingArea::OnComponentEndOverlap_Inner(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex) {
}

void AMIAFishingArea::OnComponentBeginOverlap_Inner(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult) {
}

void AMIAFishingArea::GenerateOtherSpline() {
}


