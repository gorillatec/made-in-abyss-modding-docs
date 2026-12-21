#include "MIAGeneratorSetting.h"

FMIAGeneratorSetting::FMIAGeneratorSetting() {
    this->Type = EPulseType::SIN;
    this->CycleMin = 0.00f;
    this->CycleMax = 0.00f;
    this->bOutOfSync = false;
    this->Duty = 0.00f;
    this->ScaleMin = 0.00f;
    this->ScaleMax = 0.00f;
    this->Offset = 0.00f;
    this->Amplitude = 0.00f;
}

