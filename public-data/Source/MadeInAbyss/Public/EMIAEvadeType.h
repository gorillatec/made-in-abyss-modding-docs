#pragma once
#include "CoreMinimal.h"
#include "EMIAEvadeType.generated.h"

UENUM(BlueprintType)
enum class EMIAEvadeType : uint8 {
    Forward,
    Back,
    Left,
    Right,
};

