#pragma once
#include "CoreMinimal.h"
#include "GameFramework/HUD.h"
#include "USoundTestHUD.generated.h"

UCLASS(Blueprintable, NonTransient)
class USOUNDPLUGIN_API AUSoundTestHUD : public AHUD {
    GENERATED_BODY()
public:
    AUSoundTestHUD(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void MenuUp();
    
    UFUNCTION(BlueprintCallable)
    void MenuRight();
    
    UFUNCTION(BlueprintCallable)
    void MenuOn();
    
    UFUNCTION(BlueprintCallable)
    void MenuOk();
    
    UFUNCTION(BlueprintCallable)
    void MenuLeft();
    
    UFUNCTION(BlueprintCallable)
    void MenuDown();
    
    UFUNCTION(BlueprintCallable)
    void MenuCancel();
    
};

