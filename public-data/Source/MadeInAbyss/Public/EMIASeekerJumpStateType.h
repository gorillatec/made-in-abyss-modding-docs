#pragma once
#include "CoreMinimal.h"
#include "EMIASeekerJumpStateType.generated.h"

UENUM(BlueprintType)
enum class EMIASeekerJumpStateType : uint8 {
    Start,
    Loop,
    End,
    FatalLoop,
    FatalEnd,
    StartFromStagger,
};

