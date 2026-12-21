#pragma once
#include "CoreMinimal.h"
#include "EWeatherType.generated.h"

UENUM(BlueprintType)
enum class EWeatherType : uint8 {
    Fine,
    Haze,
    Fog,
    HeavyFog,
    WhiteOut,
    Rain,
    HeavyRain,
    Thunder,
    Snow,
    Ice,
    Petals,
    Inherit,
};

