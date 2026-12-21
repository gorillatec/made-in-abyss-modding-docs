#pragma once
#include "CoreMinimal.h"
#include "EMIADamageReactType.generated.h"

UENUM(BlueprintType)
enum class EMIADamageReactType : uint8 {
    None,
    SmallForward,
    SmallBack,
    SmallLeft,
    SmallRight,
    SmallAbove,
    SmallBelow,
    MidiumForward,
    MidiumBack,
    LargeForward,
    ExLargeForward,
    ExLargeBack,
    ExLargeLeft,
    ExLargeRight,
    ExLargeAbove,
    ExLargeBelow,
};

