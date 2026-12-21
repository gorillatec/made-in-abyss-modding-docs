#pragma once
#include "CoreMinimal.h"
// Vector2D is supplied by CoreMinimal.h
#include "Components/WidgetComponent.h"
#include "MIAWidgetComponent.generated.h"

UCLASS(Blueprintable, EditInlineNew, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAWidgetComponent : public UWidgetComponent {
    GENERATED_BODY()
public:
    UMIAWidgetComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void SetRenderOffset(FVector2D renderOffset, bool bApplyingDPIScale);
    
    UFUNCTION(BlueprintCallable)
    bool IsInScreen(float screenSizeOffsetX, float screenSizeOffsetY);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector2D GetRenderOffset() const;
    
};

