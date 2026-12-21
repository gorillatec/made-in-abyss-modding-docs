#pragma once
#include "CoreMinimal.h"
#include "EMIARopeTraceResultType.generated.h"

UENUM(BlueprintType)
enum class EMIARopeTraceResultType : uint8 {
    Center,
    Top,
    Bottom,
    Left,
    Right,
    LeftOutside,
    RightOutside,
    TypeMax,
};

