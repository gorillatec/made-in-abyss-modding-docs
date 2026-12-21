#pragma once
#include "CoreMinimal.h"
#include "EMIASeekerMiddleWaistStateType.generated.h"

UENUM(BlueprintType)
enum class EMIASeekerMiddleWaistStateType : uint8 {
    Start,
    InMotion,
    End,
};

