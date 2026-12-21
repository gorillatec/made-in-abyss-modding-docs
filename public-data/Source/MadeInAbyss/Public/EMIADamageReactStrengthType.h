#pragma once
#include "CoreMinimal.h"
#include "EMIADamageReactStrengthType.generated.h"

UENUM(BlueprintType)
enum class EMIADamageReactStrengthType : uint8 {
    Small,
    Midium,
    Large,
    ExLarge,
    Default,
};

