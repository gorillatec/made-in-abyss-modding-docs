#include "MIASubGaugeSetting.h"

FMIASubGaugeSetting::FMIASubGaugeSetting() {
    this->Value = 0.00f;
    this->LifeDecrease = 0.00f;
    this->Motion = ESettingMotionKind::SMK_Normal;
    this->UIKind = EUIWarningKind::UWK_None;
    this->AttackAdditionFactor = 0.00f;
}

