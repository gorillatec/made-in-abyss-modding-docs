#pragma once
#include "CoreMinimal.h"
#include "EWindDirection.generated.h"

UENUM(BlueprintType)
enum class EWindDirection : uint8 {
    N,
    NE,
    E,
    SE,
    S,
    SW,
    W,
    NW,
    Details,
};

