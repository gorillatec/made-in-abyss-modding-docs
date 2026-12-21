#pragma once
#include "CoreMinimal.h"
#include "EMIAPlayerClimbType.generated.h"

UENUM(BlueprintType)
enum class EMIAPlayerClimbType : uint8 {
    Wall,
    Roping,
    RopingAir,
};

