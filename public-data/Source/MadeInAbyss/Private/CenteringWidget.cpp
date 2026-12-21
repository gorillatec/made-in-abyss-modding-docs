#include "CenteringWidget.h"
#include "Components/Spacer.h"

UCenteringWidget::UCenteringWidget() {
    this->DisplayNum = 1;
}

bool UCenteringWidget::SetNumberOfDisplayWidgets(const int32 InNumber) {
    DisplayNum = InNumber;
    for (int32 I = 0; I < PartsWidgets.Num(); ++I) {
        if (PartsWidgets[I]) PartsWidgets[I]->SetVisibility(I < DisplayNum ? ESlateVisibility::SelfHitTestInvisible : ESlateVisibility::Collapsed);
    }
    for (int32 I = 0; I < SpacerWidgets.Num(); ++I) {
        if (!SpacerWidgets[I]) continue;
        if (SpacerSizes.IsValidIndex(DisplayNum-1)) SpacerWidgets[I]->SetSize(SpacerSizes[DisplayNum-1]);
        SpacerWidgets[I]->SetVisibility(I + 1 < DisplayNum ? ESlateVisibility::SelfHitTestInvisible : ESlateVisibility::Collapsed);
    }
    return true;
}


