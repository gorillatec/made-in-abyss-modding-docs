#pragma once
#include "CoreMinimal.h"
#include "EMIAInputDirectionType.generated.h"

UENUM(BlueprintType)
enum class EMIAInputDirectionType : uint8 {
    Up,
    Down,
    Left,
    Right,
};

