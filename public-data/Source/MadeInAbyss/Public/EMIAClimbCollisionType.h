#pragma once
#include "CoreMinimal.h"
#include "EMIAClimbCollisionType.generated.h"

UENUM(BlueprintType)
enum class EMIAClimbCollisionType : uint8 {
    ForceMantleUp,
    DisableMantleUp,
    ForceReachedBottom,
    DisableReachedBottm,
    Wall_LV1,
    Wall_LV2,
    Wall_LV3,
    Wall_LV4,
    ForceStaggerBack,
    DisableStaggerBack,
    MantleMove,
    DisableMantleDown,
    Climbable_Ice,
    Climbable_None,
    TypeMax,
};

