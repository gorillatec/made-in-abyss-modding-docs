#include "TextLineWidget.h"
#include "Components/TextBlock.h"
#include "Components/HorizontalBox.h"
#include "Components/CanvasPanel.h"

UTextLineWidget::UTextLineWidget() {
    this->RefBasePanel = NULL;
    this->RefRubyPanel = NULL;
    this->RubyMargin = 0.00f;
    this->IndividualColor.AddDefaulted(1);
    this->TextWidth = 320.00f;
    this->FadeSpeed = 1.00f;
    this->Options = 0;
    this->PadIconWidget = NULL;
    this->PadIconScale = 1.00f;
}

void UTextLineWidget::StartFade() {
    bFadeStarted = true;
}

void UTextLineWidget::SkipFade() {
    if ((Options & 1) == 0) return;
    bFadeStarted = false;
    if (RefBasePanel) RefBasePanel->SetRenderOpacity(1.f);
    if (RefRubyPanel) RefRubyPanel->SetRenderOpacity(1.f);
    OnTextFadeEnded.Broadcast();
}

void UTextLineWidget::DrawText() {
    if (!RefBasePanel) return;
    RefBasePanel->ClearChildren();
    if (RefRubyPanel) RefRubyPanel->ClearChildren();
    auto* Text = NewObject<UTextBlock>(this);
    Text->SetText(FText::FromString(String));
    Text->SetFont(BaseFontInfo);
    Text->SetColorAndOpacity(TextColor);
    RefBasePanel->AddChild(Text);
    RefBasePanel->ForceLayoutPrepass();
    TextWidth = RefBasePanel->GetDesiredSize().X;
}


