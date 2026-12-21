#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "GameFramework/PlayerInput.h"
#include "GameFramework/PlayerInput.h"
#include "PlayerInputScriptMixinLibrary.generated.h"

class UPlayerInput;

UCLASS(Blueprintable)
class UPlayerInputScriptMixinLibrary : public UObject {
    GENERATED_BODY()
public:
    UPlayerInputScriptMixinLibrary();

    UFUNCTION(BlueprintCallable)
    static void SetMouseSensitivity(UPlayerInput* PlayerInput, const float Sensitivity);
    
    UFUNCTION(BlueprintCallable)
    static void RemoveAxisMapping(UPlayerInput* PlayerInput, const FInputAxisKeyMapping& KeyMapping);
    
    UFUNCTION(BlueprintCallable)
    static void RemoveActionMapping(UPlayerInput* PlayerInput, const FInputActionKeyMapping& KeyMapping);
    
    UFUNCTION(BlueprintCallable)
    static void InvertAxis(UPlayerInput* PlayerInput, const FName AxisName);
    
    UFUNCTION(BlueprintCallable)
    static float GetMouseSensitivityY(UPlayerInput* PlayerInput);
    
    UFUNCTION(BlueprintCallable)
    static float GetMouseSensitivityX(UPlayerInput* PlayerInput);
    
    UFUNCTION(BlueprintCallable)
    static TArray<FInputAxisKeyMapping> GetKeysForAxis(UPlayerInput* PlayerInput, const FName AxisName);
    
    UFUNCTION(BlueprintCallable)
    static TArray<FInputActionKeyMapping> GetKeysForAction(UPlayerInput* PlayerInput, const FName ActionName);
    
    UFUNCTION(BlueprintCallable)
    static TArray<FInputAxisKeyMapping> GetEngineDefinedAxisMappings(UPlayerInput* PlayerInput, const FName AxisName);
    
    UFUNCTION(BlueprintCallable)
    static TArray<FInputActionKeyMapping> GetEngineDefinedActionMappings(UPlayerInput* PlayerInput, const FName ActionName);
    
    UFUNCTION(BlueprintCallable)
    static void ForceRebuildingKeyMaps(UPlayerInput* PlayerInput, const bool bRestoreDefaults);
    
    UFUNCTION(BlueprintCallable)
    static void AddAxisMapping(UPlayerInput* PlayerInput, const FInputAxisKeyMapping& KeyMapping);
    
    UFUNCTION(BlueprintCallable)
    static void AddActionMapping(UPlayerInput* PlayerInput, const FInputActionKeyMapping& KeyMapping);
    
};

