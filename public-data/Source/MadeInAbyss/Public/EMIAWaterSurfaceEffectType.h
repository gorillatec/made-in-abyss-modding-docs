#pragma once
#include "CoreMinimal.h"
#include "EMIAWaterSurfaceEffectType.generated.h"

UENUM(BlueprintType)
enum class EMIAWaterSurfaceEffectType : uint8 {
    FootStepShallow,
    FootStepDeep,
    Jump,
    Idle,
    TypeMax,
};

