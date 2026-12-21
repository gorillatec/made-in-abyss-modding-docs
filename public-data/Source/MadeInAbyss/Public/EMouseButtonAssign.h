#pragma once
#include "CoreMinimal.h"
#include "EMouseButtonAssign.generated.h"

UENUM(BlueprintType)
enum class EMouseButtonAssign : uint8 {
    MOUSE_LEFT,
    MOUSE_RIGHT,
    MOUSE_MIDDLE,
    MOUSE_THUMB01,
    MOUSE_THUMB02,
    Num,
};

