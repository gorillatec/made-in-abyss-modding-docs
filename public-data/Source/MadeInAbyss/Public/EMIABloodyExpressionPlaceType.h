#pragma once
#include "CoreMinimal.h"
#include "EMIABloodyExpressionPlaceType.generated.h"

UENUM(BlueprintType)
enum class EMIABloodyExpressionPlaceType : uint8 {
    Face,
    Arm,
    Leg,
    Body,
    TypeMax,
};

