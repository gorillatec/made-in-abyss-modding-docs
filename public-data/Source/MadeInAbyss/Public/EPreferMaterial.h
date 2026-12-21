#pragma once
#include "CoreMinimal.h"
#include "EPreferMaterial.generated.h"

UENUM(BlueprintType)
enum class EPreferMaterial : uint8 {
    PMA_Unset,
    PMA_None,
    PMA_Fish,
    PMA_Meat,
};

