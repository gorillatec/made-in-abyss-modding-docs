#include "MIATickAnimeWidget.h"

UMIATickAnimeWidget::UMIATickAnimeWidget() {
    this->CurrentValue = 0.00f;
    this->TargetValue = -1.00f;
    this->DifferenceValue = 0.00f;
    this->Time = 0.00f;
    this->EndTime = 0.00f;
    this->bIsAnimation = false;
    this->AnimationTime = 0.50f;
}

void UMIATickAnimeWidget::SetTickAnimation(const float InCurrent, const float InTarget) {
    TargetValue = InTarget;
    CurrentValue = InCurrent;
    bIsAnimation = true;
    Time = 0.f;
    EndTime = AnimationTime;
    DifferenceValue = InTarget - InCurrent;
}


void UMIATickAnimeWidget::SetAnimationTime(const float InTime) {
    AnimationTime = InTime;
}

void UMIATickAnimeWidget::ResetTickAnimation() {
    if (bIsAnimation) {
        SetAnimeWidget(TargetValue, true);
        EndTickAnimation();
    }
}

bool UMIATickAnimeWidget::EndTickAnimation_Implementation() {
    bIsAnimation = false;
    TargetValue = -1.f;
    return false;
}

float UMIATickAnimeWidget::CalcCurrentValue() const {
    if (bIsAnimation && EndTime > 0.f) {
        return CurrentValue + (Time * DifferenceValue) / EndTime;
    }
    return CurrentValue;
}


