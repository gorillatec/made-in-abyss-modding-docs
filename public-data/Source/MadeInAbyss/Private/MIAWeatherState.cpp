#include "MIAWeatherState.h"

UMIAWeatherState::UMIAWeatherState() {
    this->ActiveVolumeIndex = 0;
    this->OverridenVolumeIndex = 0;
    this->Temperature = 22.00f;
    this->bWeatherTick = true;
    this->bOverriden = false;
}

void UMIAWeatherState::OverrideWeather(FMIAWeatherParams& WeatherParams) {
}

void UMIAWeatherState::Clear() {
}


