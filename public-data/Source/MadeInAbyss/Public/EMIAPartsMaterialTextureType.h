#pragma once
#include "CoreMinimal.h"
#include "EMIAPartsMaterialTextureType.generated.h"

UENUM(BlueprintType)
enum class EMIAPartsMaterialTextureType : uint8 {
    Base,
    Intensity,
    Normal,
    Blood,
    TypeMax,
};

