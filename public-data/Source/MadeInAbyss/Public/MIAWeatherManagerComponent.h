#pragma once
#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "EWeatherType.h"
#include "MIAWeatherParams.h"
#include "MIAWeatherManagerComponent.generated.h"

class AMIAWeatherVolume;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAWeatherManagerComponent : public UActorComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<AMIAWeatherVolume*> WeatherVolumes;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EWeatherType WeatherForecast;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ForecastTime;
    
    UMIAWeatherManagerComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void UpdateActiveWeatherParams(float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    void InitializeWeatherVolumes();
    
    UFUNCTION(BlueprintCallable)
    void InitializeWeatherState();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetNumberOfWeatherVolumes() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetActiveWeatherVolumeInfo(FMIAWeatherParams& OutWeatherParams, int32& OutVolumeIndex) const;

private:
    int32 PreviewClimate = 0;
};

