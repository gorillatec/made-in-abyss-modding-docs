#pragma once
#include "CoreMinimal.h"
#include "ETargettingPriority.generated.h"

UENUM(BlueprintType)
enum class ETargettingPriority : uint8 {
    Distance,
    Angle,
};

