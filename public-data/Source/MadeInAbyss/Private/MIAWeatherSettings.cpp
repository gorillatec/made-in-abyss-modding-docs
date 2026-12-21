#include "MIAWeatherSettings.h"

FMIAWeatherSettings::FMIAWeatherSettings() {
    this->MapNo = 0;
    this->CylinderNo = 0;
    this->ClimateNo = 0;
    this->CylinderPriority = 0;
    this->WeatherDuration = 0;
    this->TransitionDuration = 0;
    this->WeatherType = EWeatherType::Fine;
    this->Temperature = 0;
    this->Humidity = 0;
    this->WindPower = 0;
    this->WindDirection = EWindDirection::N;
    this->WindDirectionYaw = 0;
    this->WindDirectionPitch = 0;
    this->PriorityOverride = 0;
    this->bRoom = false;
}

