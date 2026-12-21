#pragma once
#include "CoreMinimal.h"
#include "Blueprint/UserWidget.h"
#include "LoadScreenWidget.generated.h"

UCLASS(Abstract, Blueprintable, EditInlineNew)
class LOADINGSCREEN_API ULoadScreenWidget : public UUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bWidgetStartWithTickEnabled;
    
    ULoadScreenWidget();

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void StartLoadScreen();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void EndLoadScreen();
    
};

