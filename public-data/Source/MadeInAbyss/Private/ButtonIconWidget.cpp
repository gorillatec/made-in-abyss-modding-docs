#include "ButtonIconWidget.h"
#include "MIAUIFunctionLibrary.h"
#include "LibUtilities.h"

UButtonIconWidget::UButtonIconWidget() {
    this->ButtonIconId = EButtonIconId::RD;
    this->SprtIconId = -1;
    this->bIsDecideRR = false;
    this->bPlatformPC = true;
    this->TextureKind = EButtonTextureKind::BTK_Unset;
    this->bMainScreen = false;
    this->bNotConvert = false;
    this->bFixedButton = false;
    this->bQTEButton = false;
}

bool UButtonIconWidget::SetTextureKind_Implementation(const EButtonTextureKind InKind) {
    TextureKind = InKind == EButtonTextureKind::BTK_Unset ? UMIAUIFunctionLibrary::GetButtonTextureKind() : InKind;
    bIsDecideRR = UMIAUIFunctionLibrary::IsDecideRR();
    bPlatformPC = ULibUtilities::IsPCPlatform();
    return false;
}

void UButtonIconWidget::SetPlatformPC() {
    bPlatformPC = ULibUtilities::IsPCPlatform();
}



void UButtonIconWidget::SetDecidedRR() {
    bIsDecideRR = UMIAUIFunctionLibrary::IsDecideRR();
}




int32 UButtonIconWidget::ConvertSpriteIdFromButtonId(const EButtonIconId ButtonId, const bool bNotConv) {
    int32 Index = int32(ButtonId);
    if (bNotConv) return Index;
    if (Index == 26) Index = int32(bIsDecideRR);
    if (Index == 27) Index = int32(!bIsDecideRR);
    if (TextureKind == EButtonTextureKind::BTK_Keyboard) {
        return bQTEButton ? UMIAUIFunctionLibrary::ConvertQTEKeyboardId(Index) : UMIAUIFunctionLibrary::ConvDefaultKeyboardId(Index,bMainScreen);
    }
    return Index;
}

int32 UButtonIconWidget::ConvertCommonButtonId(const EButtonIconId ButtonId) {
    if (ButtonId == EButtonIconId::OK) return bIsDecideRR ? 1 : 0;
    if (ButtonId == EButtonIconId::Cancel) return bIsDecideRR ? 0 : 1;
    if (ButtonId == EButtonIconId::Select && bPlatformPC && TextureKind == EButtonTextureKind::BTK_PS4) {
        return static_cast<int32>(EButtonIconId::KeyBoard00);
    }
    return static_cast<int32>(ButtonId);
}


