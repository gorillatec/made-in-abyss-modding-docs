#include "IconBaseWidget.h"
#include "Components/Image.h"
#include "Materials/MaterialInstanceDynamic.h"

UIconBaseWidget::UIconBaseWidget() {
    this->IsHorizontal = true;
    this->LineIcons = 1;
    this->ImageRef = NULL;
    this->ParameterName = TEXT("Offset");
}

bool UIconBaseWidget::SetIcon_Implementation(const int32 IconId) {
    if (!ImageRef) return false;
    if (auto* Material = ImageRef->GetDynamicMaterial()) {
        const FVector2D Cell = GetIconPosition(IconId);
        const FVector2D UV = (Cell * MoveAmount + StartPosition) / TextureSize;
        Material->SetVectorParameterValue(ParameterName, FLinearColor(UV.X, UV.Y, 0.f, 1.f));
    }
    return true;
}

FVector2D UIconBaseWidget::GetIconPosition(const int32 IconId) {
    if (LineIcons <= 0) return FVector2D::ZeroVector;
    const float Offset = float(IconId % LineIcons);
    const float Line = float(IconId / LineIcons);
    return IsHorizontal ? FVector2D(Offset, Line) : FVector2D(Line, Offset);
}


