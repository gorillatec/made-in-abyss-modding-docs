#pragma once
#include "CoreMinimal.h"
#include "EMIAFlowEnum.generated.h"

UENUM(BlueprintType)
enum class EMIAFlowEnum : uint8 {
    Continue,
    Break,
};

