#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "PlayerControllerInputScriptMixinLibrary.generated.h"

class APlayerController;
class UInputComponent;
class UPlayerInput;

UCLASS(Blueprintable)
class UPlayerControllerInputScriptMixinLibrary : public UObject {
    GENERATED_BODY()
public:
    UPlayerControllerInputScriptMixinLibrary();

    UFUNCTION(BlueprintCallable)
    static void PushInputComponent(APlayerController* PlayerController, UInputComponent* Component);
    
    UFUNCTION(BlueprintCallable)
    static void PopInputComponent(APlayerController* PlayerController, UInputComponent* Component);
    
    UFUNCTION(BlueprintCallable)
    static UPlayerInput* GetPlayerInput(APlayerController* PlayerController);
    
};

