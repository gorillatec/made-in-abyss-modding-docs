#include "MIAWeatherManagerComponent.h"
#include "MIAGameInstance.h"
#include "MIAWeatherVolume.h"
#include "MIAWeatherState.h"
#include "Kismet/GameplayStatics.h"
#include "GameFramework/Character.h"
#include "Engine/DataTable.h"

UMIAWeatherManagerComponent::UMIAWeatherManagerComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->WeatherForecast = EWeatherType::Inherit;
    this->ForecastTime = 10.00f;
}

void UMIAWeatherManagerComponent::UpdateActiveWeatherParams(float deltaTime) {
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Game || !Game->WeatherState || Game->bPauseWeather || Game->bEventWeatherEnabled) return;
    auto* State = Game->WeatherState;
    if (!State->bWeatherTick) return;
    auto* Actor = UGameplayStatics::GetPlayerCharacter(this,0);
    int32 Active = INDEX_NONE;
    for (int32 I = 0; I < WeatherVolumes.Num(); ++I) {
        auto* Area = WeatherVolumes[I];
        if (!IsValid(Area) || !Area->bActive || !Area->WeatherParams.Num()) continue;
        if (Actor && !Area->EncompassesPoint(Actor->GetActorLocation())) continue;
        if (Active < 0 || Area->Priority > WeatherVolumes[Active]->Priority) Active = I;
    }
    if (State->bOverriden) Active = State->OverridenVolumeIndex;
    if (!WeatherVolumes.IsValidIndex(Active) || !IsValid(WeatherVolumes[Active])) return;
    const auto& Choices = WeatherVolumes[Active]->WeatherParams;
    if (!Choices.Num()) return;
    if (State->ActiveVolumeIndex != Active) { ForecastTime = 0.f; PreviewClimate = 0; }
    State->ActiveVolumeIndex = Active;
    PreviewClimate %= Choices.Num();
    ForecastTime += deltaTime;
    if (Choices[PreviewClimate].WeatherDuration > 0.f && ForecastTime >= Choices[PreviewClimate].WeatherDuration) {
        ForecastTime = 0.f;
        PreviewClimate = (PreviewClimate + 1) % Choices.Num();
    }
    const auto& Target = Choices[PreviewClimate];
    float Before = State->ActiveWeatherParams.Temperature;
    State->ActiveWeatherParams = Target;
    if (deltaTime > 0.f && Target.TransitionDuration > 0.f) State->ActiveWeatherParams.Temperature =
        FMath::FInterpTo(Before,Target.Temperature,deltaTime,1.f/Target.TransitionDuration);
    State->Temperature = State->ActiveWeatherParams.Temperature;
    WeatherForecast = Target.WeatherType;
}

void UMIAWeatherManagerComponent::InitializeWeatherVolumes() {
    WeatherVolumes.Reset();
    TArray<AActor*> Found;
    UGameplayStatics::GetAllActorsOfClass(this,AMIAWeatherVolume::StaticClass(),Found);
    auto* Game = UMIAGameInstance::GetGameInstance();
    const auto* Table = LoadObject<UDataTable>(nullptr,TEXT("/Game/MadeInAbyss/Maps/Environment/DT_WeatherSettings.DT_WeatherSettings"));
    TArray<FMIAWeatherSettings*> Rows;
    if (Table) Table->GetAllRows<FMIAWeatherSettings>(TEXT("Weather"),Rows);
    for (auto* Actor : Found) {
        auto* Area = Cast<AMIAWeatherVolume>(Actor);
        if (!Area) continue;
        WeatherVolumes.Add(Area);
        for (auto* Row : Rows) if (Row && Game && Row->MapNo == Game->PlayMapNo) Area->SetupWeather(*Row);
    }
    WeatherVolumes.Sort([](const AMIAWeatherVolume& A, const AMIAWeatherVolume& B){ return A.WeatherVolumeNo < B.WeatherVolumeNo; });
}

void UMIAWeatherManagerComponent::InitializeWeatherState() {
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Game) return;
    if (!Game->WeatherState) Game->WeatherState = NewObject<UMIAWeatherState>(Game);
    auto* State = Game->WeatherState;
    State->WeatherVolumeStates.Reset();
    for (auto* Area : WeatherVolumes) if (Area) {
        FMIAWeatherVolumeState Info;
        Info.No = Area->WeatherVolumeNo;
        State->WeatherVolumeStates.Add(Info);
    }
    State->ActiveVolumeIndex = INDEX_NONE;
    State->bWeatherTick = true;
    ForecastTime = 0.f;
    PreviewClimate = 0;
    UpdateActiveWeatherParams(0.f);
}

int32 UMIAWeatherManagerComponent::GetNumberOfWeatherVolumes() const {
    return 0;
}

void UMIAWeatherManagerComponent::GetActiveWeatherVolumeInfo(FMIAWeatherParams& OutWeatherParams, int32& OutVolumeIndex) const {
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Game) return;
    if (Game->bEventWeatherEnabled) {
        OutWeatherParams = Game->EventWeatherParams;
        OutVolumeIndex = Game->EventWeatherVolumeIndex;
    } else if (auto* State = Game->WeatherState) {
        OutWeatherParams = State->ActiveWeatherParams;
        OutVolumeIndex = State->bOverriden ? State->OverridenVolumeIndex : State->ActiveVolumeIndex;
    }
}


