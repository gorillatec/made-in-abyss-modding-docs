#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "Templates/SubclassOf.h"
#include "WidgetBlueprintStatics.generated.h"

class APlayerController;
class UUserWidget;

UCLASS(Blueprintable)
class UWidgetBlueprintStatics : public UObject {
    GENERATED_BODY()
public:
    UWidgetBlueprintStatics();

    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static UUserWidget* CreateWidget(UObject* WorldContextObject, TSubclassOf<UUserWidget> WidgetType, APlayerController* OwningPlayer);
    
};

