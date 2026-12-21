#pragma once
#include "CoreMinimal.h"
#include "EMIASeekerLockOnType.generated.h"

UENUM(BlueprintType)
enum class EMIASeekerLockOnType : uint8 {
    Normal,
    ChargeA,
    ChargeB,
};

