#include "MIASkillIconWidget.h"

UMIASkillIconWidget::UMIASkillIconWidget() {
    this->skillId = 0;
    this->LeftId = -1;
    this->RightId = -1;
    this->UpId = -1;
    this->DownId = -1;
    this->RepeatedlyStop = 0;
}



int32 UMIASkillIconWidget::CursorControl(const EDPadAssign Assign, const bool bRepeat) {
    if (bRepeat && (uint32(RepeatedlyStop) & (1u << ((uint8(Assign) - 1) & 31)))) return INDEX_NONE;
    switch (Assign) {
    case EDPadAssign::PAD_LU: return UpId;
    case EDPadAssign::PAD_LD: return DownId;
    case EDPadAssign::PAD_LL: return LeftId;
    case EDPadAssign::PAD_LR: return RightId;
    default: return INDEX_NONE;
    }
}


