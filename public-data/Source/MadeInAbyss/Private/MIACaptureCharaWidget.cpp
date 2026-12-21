#include "MIACaptureCharaWidget.h"

UMIACaptureCharaWidget::UMIACaptureCharaWidget() {
    this->CaptureCharacter = NULL;
    this->ArrangementIndex = 0;
}


int32 UMIACaptureCharaWidget::GetRuckId(const FMIAEquipCostume InCostume) const {
    return InCostume.EquipmentParts.IsValidIndex(5) ? InCostume.EquipmentParts[5] : 0;
}


