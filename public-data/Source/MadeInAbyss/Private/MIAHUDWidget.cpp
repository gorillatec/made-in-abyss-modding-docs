#include "MIAHUDWidget.h"
#include "Animation/WidgetAnimation.h"

UMIAHUDWidget::UMIAHUDWidget() {
    this->InOutRef = NULL;
    this->bIsEndedInOutAnime = false;
    this->bIsPlayOut = false;
    this->bHidedPlate = false;
    this->bDisplayLimit = false;
    this->bRisingLoad = false;
}

void UMIAHUDWidget::ShowPlateOmitAnime_Implementation(const bool bDisplay) {
    bHidedPlate = !bDisplay;
    SetVisibility(bDisplay ? ESlateVisibility::SelfHitTestInvisible : ESlateVisibility::Collapsed);
}

void UMIAHUDWidget::ShowPlate_Implementation(const bool bDisplay) {
    if (bDisplayLimit) return;
    if (bRisingLoad) { bRestoreAfterLoad = bDisplay; return; }
    ShowPlateOmitAnime(bDisplay);
}

bool UMIAHUDWidget::SetRisingLoad_Implementation(const bool bFlag) {
    bRisingLoad = bFlag;
    if (!bDisplayLimit) {
        if (bFlag) { bRestoreAfterLoad = !bHidedPlate; ShowPlateOmitAnime(false); }
        else if (bRestoreAfterLoad) ShowPlateOmitAnime(true);
    }
    return false;
}

bool UMIAHUDWidget::SetDisplayLimit_Implementation(const bool bFlag) {
    bDisplayLimit = bFlag;
    if (!bRisingLoad && IsVisible() == bFlag) ShowPlateOmitAnime(!bFlag);
    return false;
}

bool UMIAHUDWidget::IsShowPlate() const {
    return !bHidedPlate;
}

bool UMIAHUDWidget::ForceHideProcess_Implementation() {
    return false;
}

void UMIAHUDWidget::AnimeSkipIn_Implementation() {
    bIsPlayOut = false;
    bIsEndedInOutAnime = !IsVisible() || !InOutRef;
    if (!bIsEndedInOutAnime) PlayAnimation(InOutRef, InOutRef->GetEndTime(), 1, EUMGSequencePlayMode::Forward);
}

void UMIAHUDWidget::AnimeOut_Implementation(const float DelayTime) {
    bIsPlayOut = true;
    bIsEndedInOutAnime = !IsVisible() || !InOutRef;
    if (!bIsEndedInOutAnime) PlayAnimation(InOutRef, FMath::Max(0.f,DelayTime), 1, EUMGSequencePlayMode::Reverse);
}

void UMIAHUDWidget::AnimeIn_Implementation(const float DelayTime) {
    bIsPlayOut = false;
    bIsEndedInOutAnime = !IsVisible() || !InOutRef;
    if (!bIsEndedInOutAnime) PlayAnimation(InOutRef, FMath::Max(0.f,DelayTime), 1, EUMGSequencePlayMode::Forward);
}


