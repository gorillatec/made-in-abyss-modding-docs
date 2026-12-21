#pragma once
#include "CoreMinimal.h"
#include "EPBCategory.generated.h"

UENUM(BlueprintType)
enum class EPBCategory : uint8 {
    PBC_Enemy,
    PBC_Character,
    PBC_Relics,
    PBC_Item,
    Num,
};

