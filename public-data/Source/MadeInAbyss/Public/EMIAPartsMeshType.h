#pragma once
#include "CoreMinimal.h"
#include "EMIAPartsMeshType.generated.h"

UENUM(BlueprintType)
enum class EMIAPartsMeshType : uint8 {
    Unknown,
    Body,
    Face,
    Hair,
    Hat,
    Tops,
    Bottoms,
    Glove,
    Boots,
    Backpack,
    Whistle,
    Misc,
    Misc2,
    Misc3,
    Misc4,
    TypeMax,
};

