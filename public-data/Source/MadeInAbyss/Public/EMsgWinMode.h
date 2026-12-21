#pragma once
#include "CoreMinimal.h"
#include "EMsgWinMode.generated.h"

UENUM(BlueprintType)
enum class EMsgWinMode : uint8 {
    MWM_Close,
    MWM_Open,
    MWM_Wait,
};

