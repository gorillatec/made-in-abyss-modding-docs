#include "FootIKComponent.h"

UFootIKComponent::UFootIKComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->HipOffset = 0.00f;
    this->CapsuleHalfHeight = 0.00f;
    this->bEnableSystem = false;
    this->EnableUpdateIKCount = 1;
}

void UFootIKComponent::UpdateHipOffset(const float TargetPos, const float deltaTime) {
}

void UFootIKComponent::UpdateFootRotation(const EFootIKPartsType PartsType, const FRotator& TargetRotation, const float deltaTime) {
}

void UFootIKComponent::UpdateFootOffset(const EFootIKPartsType PartsType, const float TargetPos, const float deltaTime) {
}

void UFootIKComponent::UpdateCapsuleHalfHeight(const float InHipOffset, const bool bReset, const float deltaTime) {
}

void UFootIKComponent::ResetVariables(const float deltaTime) {
}

void UFootIKComponent::ResetEnableUpdateIKCount() {
}

int32 UFootIKComponent::GetPlacementNum() const {
    return 0;
}

FFootIKPlacement UFootIKComponent::GetPlacement(const EFootIKPartsType PartsType) const {
    return FFootIKPlacement{};
}

void UFootIKComponent::EnableUpdateIK(bool bEnable) {
    EnableUpdateIKCount += bEnable ? 1 : -1;
}

void UFootIKComponent::DisableUpdateIK(bool bDisable) {
}


