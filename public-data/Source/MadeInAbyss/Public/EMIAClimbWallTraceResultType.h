#pragma once
#include "CoreMinimal.h"
#include "EMIAClimbWallTraceResultType.generated.h"

UENUM(BlueprintType)
enum class EMIAClimbWallTraceResultType : uint8 {
    Center,
    Top,
    Bottom,
    Left,
    Right,
    Face,
    AltTop,
    AltBottom,
    TypeMax,
};

