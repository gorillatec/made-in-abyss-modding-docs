#include "HelpBaseWidget.h"

UHelpBaseWidget::UHelpBaseWidget() {
    this->bMainScreen = false;
    this->TextureKind = EButtonTextureKind::BTK_Unset;
}

bool UHelpBaseWidget::SetTextureKind_Implementation(const EButtonTextureKind InKind) {
    TextureKind = InKind;
    return false;
}

TArray<FIconMessageInfomation> UHelpBaseWidget::InterpretHelpIconMessage(const FString& Message) {
    TArray<FIconMessageInfomation> Parts;
    FString Rest = Message;
    while (!Rest.IsEmpty()) {
        FIconMessageInfomation Part;
        Part.ButtonId = INDEX_NONE;
        const int32 Begin = Rest.Find(TEXT("{"));
        const int32 End = Begin >= 0 ? Rest.Find(TEXT("}"), ESearchCase::CaseSensitive, ESearchDir::FromStart, Begin) : -1;
        if (Begin < 0 || End < 0) { Part.Message = Rest; Rest.Reset(); }
        else {
            const FString Token = Rest.Mid(Begin+1, End-Begin-1);
            if (Token.IsNumeric()) { Part.Message = Rest.Left(Begin); Part.ButtonId = FCString::Atoi(*Token); }
            else Part.Message = Rest.Left(End+1);
            Rest = Rest.Mid(End+1);
        }
        Parts.Add(Part);
    }
    return Parts;
}









