#include "MIAWeatherParams.h"

FMIAWeatherParams::FMIAWeatherParams() {
    this->WindDirection = FRotator::ZeroRotator;
    this->WeatherDuration = 0.00f;
    this->TransitionDuration = 0.00f;
    this->Temperature = 0.00f;
    this->Humidity = 0.00f;
    this->WindPower = 0.00f;
    this->WeatherType = EWeatherType::Fine;
    this->Priority = 0;
    this->bRoom = false;
}

