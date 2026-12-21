#pragma once
#include "CoreMinimal.h"
#include "EGimmickInput.generated.h"

UENUM(BlueprintType)
enum class EGimmickInput : uint8 {
    Activate,
    AltAction,
    SpAction,
    Cancel,
    Num,
    Any,
};

