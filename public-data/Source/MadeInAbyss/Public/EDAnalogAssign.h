#pragma once
#include "CoreMinimal.h"
#include "EDAnalogAssign.generated.h"

UENUM(BlueprintType)
enum class EDAnalogAssign : uint8 {
    None,
    PAD_ANALOG_RU,
    PAD_ANALOG_RD,
    PAD_ANALOG_RL,
    PAD_ANALOG_RR,
};

