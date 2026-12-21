#pragma once
#include "CoreMinimal.h"
#include "EDAnalogAssignFlags.generated.h"

UENUM(BlueprintType)
enum class EDAnalogAssignFlags : uint8 {
    PAD_ANALOG_RU,
    PAD_ANALOG_RD,
    PAD_ANALOG_RL,
    PAD_ANALOG_RR,
    Num,
};

