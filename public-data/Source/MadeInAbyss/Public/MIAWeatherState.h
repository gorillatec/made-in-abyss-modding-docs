#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "MIAWeatherParams.h"
#include "MIAWeatherVolumeState.h"
#include "MIAWeatherState.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAWeatherState : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAWeatherVolumeState> WeatherVolumeStates;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAWeatherParams ActiveWeatherParams;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ActiveVolumeIndex;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 OverridenVolumeIndex;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Temperature;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bWeatherTick;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bOverriden;
    
    UMIAWeatherState();

    UFUNCTION(BlueprintCallable)
    void OverrideWeather(FMIAWeatherParams& WeatherParams);
    
    UFUNCTION(BlueprintCallable)
    void Clear();
    
};

