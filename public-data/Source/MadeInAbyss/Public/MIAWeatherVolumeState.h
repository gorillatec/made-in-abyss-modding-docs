#pragma once
#include "CoreMinimal.h"
#include "MIAWeatherVolumeState.generated.h"

USTRUCT(BlueprintType)
struct FMIAWeatherVolumeState {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 No;
    
    MADEINABYSS_API FMIAWeatherVolumeState();
};

