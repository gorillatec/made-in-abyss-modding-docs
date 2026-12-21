#pragma once
#include "CoreMinimal.h"
#include "EMIASignificanceLevel.generated.h"

UENUM(BlueprintType)
enum class EMIASignificanceLevel : uint8 {
    None,
    Low,
    Middle,
    High,
    Num,
};

