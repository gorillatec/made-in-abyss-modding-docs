#pragma once
#include "CoreMinimal.h"
#include "EMenuItemTabIcon.generated.h"

UENUM(BlueprintType)
enum class EMenuItemTabIcon : uint8 {
    MITI_Tent,
    MITI_ItemBox,
    MITI_Important,
    MITI_Rucksack,
    MITI_SubPack,
};

