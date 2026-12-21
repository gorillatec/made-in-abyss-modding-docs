#pragma once
#include "CoreMinimal.h"
#include "EPulseType.generated.h"

UENUM(BlueprintType)
enum class EPulseType : uint8 {
    SIN,
    SQUARE,
    TRIANGLE,
    SAWTOOTH,
};

