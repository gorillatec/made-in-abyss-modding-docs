#pragma once
#include "CoreMinimal.h"
#include "EMIACookingEffectType.generated.h"

UENUM(BlueprintType)
enum class EMIACookingEffectType : uint8 {
    NoEffect,
    Steam,
    SteamAndHeat,
};

