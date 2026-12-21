#pragma once
#include "CoreMinimal.h"
#include "EMIALockOnMoveType.generated.h"

UENUM(BlueprintType)
enum class EMIALockOnMoveType : uint8 {
    Forward,
    Back,
    Left,
    Right,
};

