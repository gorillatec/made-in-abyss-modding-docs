#include "MIAEventWidget.h"

UMIAEventWidget::UMIAEventWidget() {
    this->BacklogWidget = NULL;
    this->HelpMode = EMsgWinMode::MWM_Close;
    this->bIsHelpBusy = false;
    this->bPlayHelpOut = false;
    this->BeltMode = EMsgWinMode::MWM_Close;
    this->bIsBeltBusy = false;
    this->bPlayBeltOut = false;
    this->KeyIcon = EKeyIconKind::KIK_Hide;
    this->CallKind = EShopKind::SK_ToolShop;
    this->CallAction = EShopActionKind::SAK_Buy;
    this->bIsBought = false;
}









void UMIAEventWidget::SetBacklog(const int32 VoiceId, const FText Name, const FText Message) {
}







bool UMIAEventWidget::IsShopBought() const {
    return false;
}




bool UMIAEventWidget::IsHelpBusy() const {
    return false;
}

bool UMIAEventWidget::IsBeltBusy() const {
    return false;
}





EKeyIconKind UMIAEventWidget::GetKeyIcon() const {
    return EKeyIconKind::KIK_Hide;
}

int32 UMIAEventWidget::GetBacklogNum() const {
    return 0;
}
















void UMIAEventWidget::ClearBacklog() {
}


bool UMIAEventWidget::CanSetPushIcon() const {
    return static_cast<uint8>(KeyIcon) != 2 && static_cast<uint8>(KeyIcon) != 3;
}




