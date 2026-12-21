#include "MIAWeatherVolume.h"
#include "Kismet/GameplayStatics.h"
#include "GameFramework/Pawn.h"

AMIAWeatherVolume::AMIAWeatherVolume(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->Tags.AddDefaulted(1);
    this->WeatherVolumeNo = 0;
    this->Priority = 0;
    this->bActive = false;
    this->WindDirectionArrows.AddDefaulted(4);
}

void AMIAWeatherVolume::SetupWeather(const FMIAWeatherSettings& Settings) {
    if (Settings.CylinderNo != WeatherVolumeNo || Settings.ClimateNo <= 0 || Settings.ClimateNo > 65535) return;
    if (WeatherParams.Num() < Settings.ClimateNo) WeatherParams.SetNum(Settings.ClimateNo);
    Priority = Settings.PriorityOverride < 0 ? Settings.CylinderPriority : Settings.PriorityOverride;
    auto& Climate = WeatherParams[Settings.ClimateNo - 1];
    Climate.WeatherDuration = Settings.WeatherDuration;
    Climate.TransitionDuration = Settings.TransitionDuration;
    Climate.Temperature = Settings.Temperature;
    Climate.Humidity = Settings.Humidity;
    Climate.WindPower = Settings.WindPower;
    Climate.WeatherType = Settings.WeatherType;
    Climate.bRoom = Settings.bRoom;
    static constexpr float Yaw[] = {180.f,-135.f,-90.f,-45.f,0.f,45.f,90.f,135.f};
    const int32 Direction = int32(Settings.WindDirection);
    Climate.WindDirection = Settings.WindDirection == EWindDirection::Details ?
        FRotator(Settings.WindDirectionPitch,Settings.WindDirectionYaw,0.f) : FRotator(0.f,Direction < 8 ? Yaw[Direction] : 0.f,0.f);
}

bool AMIAWeatherVolume::IsActive() const {
    return WeatherVolumeNo == 0 || bActive;
}

void AMIAWeatherVolume::EndOverlap(AActor* OverlappedActor, AActor* OtherActor) {
    if (WeatherVolumeNo && OtherActor && OtherActor == UGameplayStatics::GetPlayerPawn(this, 0)) bActive = false;
}

void AMIAWeatherVolume::BeginOverlap(AActor* OverlappedActor, AActor* OtherActor) {
    if (WeatherVolumeNo && OtherActor && OtherActor == UGameplayStatics::GetPlayerPawn(this, 0)) bActive = true;
}


