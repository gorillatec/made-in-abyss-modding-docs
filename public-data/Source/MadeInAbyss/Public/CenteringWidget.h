#pragma once
#include "CoreMinimal.h"
// Vector2D is supplied by CoreMinimal.h
#include "PauseUserWidget.h"
#include "CenteringWidget.generated.h"

class USpacer;
class UWidget;

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UCenteringWidget : public UPauseUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    TArray<UWidget*> PartsWidgets;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    TArray<USpacer*> SpacerWidgets;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 DisplayNum;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FVector2D> SpacerSizes;
    
    UCenteringWidget();

    UFUNCTION(BlueprintCallable)
    bool SetNumberOfDisplayWidgets(const int32 InNumber);
    
};

