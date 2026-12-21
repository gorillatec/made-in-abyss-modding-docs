#pragma once
#include "CoreMinimal.h"
#include "EMIAKaginematsuArrowType.generated.h"

UENUM(BlueprintType)
enum class EMIAKaginematsuArrowType : uint8 {
    RopeTop,
    RopeBottom,
    HookPoint,
    ApproachTop,
    HakenSet,
};

