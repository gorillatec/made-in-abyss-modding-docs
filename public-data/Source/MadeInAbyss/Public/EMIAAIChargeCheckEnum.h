#pragma once
#include "CoreMinimal.h"
#include "EMIAAIChargeCheckEnum.generated.h"

UENUM(BlueprintType)
enum class EMIAAIChargeCheckEnum : uint8 {
    NotMove,
    Assault,
    NotReach,
};

