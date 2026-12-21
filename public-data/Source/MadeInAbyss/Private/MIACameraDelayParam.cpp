#include "MIACameraDelayParam.h"

FMIACameraDelayParam::FMIACameraDelayParam() {
    this->DelayTime = 0.00f;
    this->InterpTime = 0.00f;
    this->EasingFunc = EEasingFunc::Linear;
    this->bEnableStateStart = false;
    this->bEnableStateEnd = false;
}

