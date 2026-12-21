#pragma once
#include "CoreMinimal.h"
#include "EMIASeekerChargeState.generated.h"

UENUM(BlueprintType)
enum class EMIASeekerChargeState : uint8 {
    None,
    Charging,
};

