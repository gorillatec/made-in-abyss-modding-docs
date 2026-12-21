#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "Components/InputComponent.h"
#include "Components/InputComponent.h"
#include "Components/InputComponent.h"
#include "Components/InputComponent.h"
#include "InputCoreTypes.h"
#include "Framework/Commands/InputChord.h"
#include "InputComponentScriptMixinLibrary.generated.h"

class UInputComponent;

UCLASS(Blueprintable)
class UInputComponentScriptMixinLibrary : public UObject {
    GENERATED_BODY()
public:
    UInputComponentScriptMixinLibrary();

    UFUNCTION(BlueprintCallable)
    static void BindVectorAxis(UInputComponent* Component, const FKey& AxisKey, const FInputVectorAxisHandlerDynamicSignature& Delegate);
    
    UFUNCTION(BlueprintCallable)
    static void BindKey(UInputComponent* Component, const FKey& Key, TEnumAsByte<EInputEvent> KeyEvent, const FInputActionHandlerDynamicSignature& Delegate, bool bConsumeInput);
    
    UFUNCTION(BlueprintCallable)
    static void BindChord(UInputComponent* Component, const FInputChord& Chord, TEnumAsByte<EInputEvent> KeyEvent, const FInputActionHandlerDynamicSignature& Delegate);
    
    UFUNCTION(BlueprintCallable)
    static void BindAxisKey(UInputComponent* Component, const FName& AxisKey, const FInputAxisHandlerDynamicSignature& Delegate);
    
    UFUNCTION(BlueprintCallable)
    static void BindAxis(UInputComponent* Component, const FName& AxisName, const FInputAxisHandlerDynamicSignature& Delegate);
    
    UFUNCTION(BlueprintCallable)
    static void BindAction(UInputComponent* Component, const FName& ActionName, TEnumAsByte<EInputEvent> KeyEvent, const FInputActionHandlerDynamicSignature& Delegate);
    
};

