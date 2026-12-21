#pragma once
#include "CoreMinimal.h"
#include "EMIAPartsMeshConditionBits.generated.h"

UENUM(BlueprintType)
enum class EMIAPartsMeshConditionBits : uint8 {
    IfBackpackIgnore,
    IfBackpackOn,
    IfBackpackOff,
    IfHatIgnore,
    IfHatOn,
    IfHatOff,
};

