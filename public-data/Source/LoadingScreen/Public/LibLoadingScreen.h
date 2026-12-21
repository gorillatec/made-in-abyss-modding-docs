#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "LibLoadingScreen.generated.h"

UCLASS(Blueprintable)
class LOADINGSCREEN_API ULibLoadingScreen : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    ULibLoadingScreen();

    UFUNCTION(BlueprintCallable)
    static void StopLoadingScreen();
    
    UFUNCTION(BlueprintCallable)
    static void PlayLoadingScreen(const bool bPlayUntilStopped, const float PlayTime);
    
};

