#pragma once
#include "CoreMinimal.h"
#include "EMIAPartsMaterialTargetType.generated.h"

UENUM(BlueprintType)
enum class EMIAPartsMaterialTargetType : uint8 {
    Unknown,
    EyeL,
    EyeR,
    Face,
    Skin,
    Hair,
    Inner,
    Ear,
    TypeMax,
};

