#include "PlayerInputScriptMixinLibrary.h"

UPlayerInputScriptMixinLibrary::UPlayerInputScriptMixinLibrary() {
}

void UPlayerInputScriptMixinLibrary::SetMouseSensitivity(UPlayerInput* PlayerInput, const float Sensitivity) {
}

void UPlayerInputScriptMixinLibrary::RemoveAxisMapping(UPlayerInput* PlayerInput, const FInputAxisKeyMapping& KeyMapping) {
}

void UPlayerInputScriptMixinLibrary::RemoveActionMapping(UPlayerInput* PlayerInput, const FInputActionKeyMapping& KeyMapping) {
}

void UPlayerInputScriptMixinLibrary::InvertAxis(UPlayerInput* PlayerInput, const FName AxisName) {
}

float UPlayerInputScriptMixinLibrary::GetMouseSensitivityY(UPlayerInput* PlayerInput) {
    return 0.0f;
}

float UPlayerInputScriptMixinLibrary::GetMouseSensitivityX(UPlayerInput* PlayerInput) {
    return 0.0f;
}

TArray<FInputAxisKeyMapping> UPlayerInputScriptMixinLibrary::GetKeysForAxis(UPlayerInput* PlayerInput, const FName AxisName) {
    return TArray<FInputAxisKeyMapping>();
}

TArray<FInputActionKeyMapping> UPlayerInputScriptMixinLibrary::GetKeysForAction(UPlayerInput* PlayerInput, const FName ActionName) {
    return TArray<FInputActionKeyMapping>();
}

TArray<FInputAxisKeyMapping> UPlayerInputScriptMixinLibrary::GetEngineDefinedAxisMappings(UPlayerInput* PlayerInput, const FName AxisName) {
    return TArray<FInputAxisKeyMapping>();
}

TArray<FInputActionKeyMapping> UPlayerInputScriptMixinLibrary::GetEngineDefinedActionMappings(UPlayerInput* PlayerInput, const FName ActionName) {
    return TArray<FInputActionKeyMapping>();
}

void UPlayerInputScriptMixinLibrary::ForceRebuildingKeyMaps(UPlayerInput* PlayerInput, const bool bRestoreDefaults) {
}

void UPlayerInputScriptMixinLibrary::AddAxisMapping(UPlayerInput* PlayerInput, const FInputAxisKeyMapping& KeyMapping) {
}

void UPlayerInputScriptMixinLibrary::AddActionMapping(UPlayerInput* PlayerInput, const FInputActionKeyMapping& KeyMapping) {
}


