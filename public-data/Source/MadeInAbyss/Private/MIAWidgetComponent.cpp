#include "MIAWidgetComponent.h"
#include "Kismet/GameplayStatics.h"
#include "GameFramework/PlayerController.h"
#include "Blueprint/UserWidget.h"

UMIAWidgetComponent::UMIAWidgetComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
}

void UMIAWidgetComponent::SetRenderOffset(FVector2D renderOffset, bool bApplyingDPIScale) {
    if (auto* Display = GetUserWidgetObject()) Display->SetRenderTranslation(renderOffset);
}

bool UMIAWidgetComponent::IsInScreen(float screenSizeOffsetX, float screenSizeOffsetY) {
    auto* PC = UGameplayStatics::GetPlayerController(this,0);
    FVector2D Point;
    if (!PC || !PC->ProjectWorldLocationToScreen(GetComponentLocation(),Point)) return false;
    int32 X, Y;
    PC->GetViewportSize(X,Y);
    return Point.X >= -screenSizeOffsetX && Point.X <= X + screenSizeOffsetX && Point.Y >= -screenSizeOffsetY && Point.Y <= Y + screenSizeOffsetY;
}

FVector2D UMIAWidgetComponent::GetRenderOffset() const {
    auto* Display = GetUserWidgetObject();
    return Display ? Display->RenderTransform.Translation : FVector2D::ZeroVector;
}


