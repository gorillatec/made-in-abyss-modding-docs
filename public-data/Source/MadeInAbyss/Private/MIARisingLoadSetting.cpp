#include "MIARisingLoadSetting.h"

FMIARisingLoadSetting::FMIARisingLoadSetting() {
    this->RisingLoadValue = 0.00f;
    this->RisingLoadGaugeMax = 0.00f;
    this->RisingLoadResistanceFctor = 0.00f;
    this->LifeSubtraction = 0.00f;
    this->SatietySubtraction = 0.00f;
    this->LifeReductionLimiter = 0.00f;
}

