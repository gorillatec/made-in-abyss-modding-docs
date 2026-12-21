#include "MIAEventPictureActor.h"
#include "Components/SceneComponent.h"
#include "MIAWidgetComponent.h"

AMIAEventPictureActor::AMIAEventPictureActor(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->RootComponent = CreateDefaultSubobject<USceneComponent>(TEXT("SceneComponent"));
    this->WidgetComponent = CreateDefaultSubobject<UMIAWidgetComponent>(TEXT("PictureWidget"));
    this->PictureWidget = NULL;
    this->ID = 1;
    this->PlaySpeed = 1.00f;
    this->Space = EWidgetSpace::Screen;
    this->bIsLoading = true;
    this->bIsBusy = false;
    this->WidgetComponent->SetupAttachment(RootComponent);
}

bool AMIAEventPictureActor::SetRenderOffset(const FVector2D renderOffset, const bool bApplyingDPIScale) {
    return false;
}



FVector2D AMIAEventPictureActor::GetRenderOffset() const {
    return FVector2D{};
}



