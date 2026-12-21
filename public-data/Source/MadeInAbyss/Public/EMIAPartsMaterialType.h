#pragma once
#include "CoreMinimal.h"
#include "EMIAPartsMaterialType.generated.h"

UENUM(BlueprintType)
enum class EMIAPartsMaterialType : uint8 {
    Unknown,
    Eye,
    Face,
    Skin,
    SkinForRoomwear,
    Hair,
    Inner,
    Ear,
    TypeMax,
};

