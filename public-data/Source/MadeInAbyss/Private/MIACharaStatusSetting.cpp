#include "MIACharaStatusSetting.h"

UMIACharaStatusSetting::UMIACharaStatusSetting() {
    this->RucksackWeights.AddDefaulted(3);
    this->SignOfMarginRate = 0.00f;
    this->RedWhistleTimes.AddDefaulted(5);
    this->BlueWhistleTimes.AddDefaulted(5);
    this->MoonWhistleTimes.AddDefaulted(5);
    this->BlackWhistleTimes.AddDefaulted(5);
    this->WhiteWhistleTimes.AddDefaulted(5);
    this->SatietyFatigueThreshold = 0.00f;
}

void UMIACharaStatusSetting::SettingDump() {
}

void UMIACharaStatusSetting::Import() {
}


