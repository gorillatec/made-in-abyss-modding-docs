#include "InputComponentScriptMixinLibrary.h"

UInputComponentScriptMixinLibrary::UInputComponentScriptMixinLibrary() {
}

void UInputComponentScriptMixinLibrary::BindVectorAxis(UInputComponent* Component, const FKey& AxisKey, const FInputVectorAxisHandlerDynamicSignature& Delegate) {
}

void UInputComponentScriptMixinLibrary::BindKey(UInputComponent* Component, const FKey& Key, TEnumAsByte<EInputEvent> KeyEvent, const FInputActionHandlerDynamicSignature& Delegate, bool bConsumeInput) {
}

void UInputComponentScriptMixinLibrary::BindChord(UInputComponent* Component, const FInputChord& Chord, TEnumAsByte<EInputEvent> KeyEvent, const FInputActionHandlerDynamicSignature& Delegate) {
}

void UInputComponentScriptMixinLibrary::BindAxisKey(UInputComponent* Component, const FName& AxisKey, const FInputAxisHandlerDynamicSignature& Delegate) {
}

void UInputComponentScriptMixinLibrary::BindAxis(UInputComponent* Component, const FName& AxisName, const FInputAxisHandlerDynamicSignature& Delegate) {
}

void UInputComponentScriptMixinLibrary::BindAction(UInputComponent* Component, const FName& ActionName, TEnumAsByte<EInputEvent> KeyEvent, const FInputActionHandlerDynamicSignature& Delegate) {
}


