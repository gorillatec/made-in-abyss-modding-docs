#include "CenterTextWidget.h"
#include "Components/TextBlock.h"

UCenterTextWidget::UCenterTextWidget() {
}

void UCenterTextWidget::ReflectFont() {
    for (auto* Part : PartsWidgets) if (auto* Text = Cast<UTextBlock>(Part)) {
        Text->SetFont(FontInfo);
        Text->SetColorAndOpacity(TextColor);
    }
}

void UCenterTextWidget::DrawMessage(const FText Message) {
    TArray<FString> Lines;
    Message.ToString().ParseIntoArrayLines(Lines,false);
    SetNumberOfDisplayWidgets(Lines.Num());
    for (int32 I = 0; I < PartsWidgets.Num(); ++I) {
        if (auto* Part = Cast<UTextBlock>(PartsWidgets[I])) Part->SetText(Lines.IsValidIndex(I) ? FText::FromString(Lines[I]) : FText::GetEmpty());
    }
    ReflectFont();
}

void UCenterTextWidget::ClearText() {
    for (UWidget* Part : PartsWidgets) {
        if (auto* Block = Cast<UTextBlock>(Part)) Block->SetText(FText::GetEmpty());
    }
}


