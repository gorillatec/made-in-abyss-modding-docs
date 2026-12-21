#pragma once
#include "CoreMinimal.h"
#include "ECostumePart.generated.h"

UENUM(BlueprintType)
enum class ECostumePart : uint8 {
    CPK_Head,
    CPK_Tops,
    CPK_Bottoms,
    CPK_Hand,
    CPK_Legs,
    CPK_Rucksack,
    Num,
};

