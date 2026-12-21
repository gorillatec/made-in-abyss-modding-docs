#pragma once
#include "CoreMinimal.h"
#include "EMenuItemTabKind.generated.h"

UENUM(BlueprintType)
enum class EMenuItemTabKind : uint8 {
    MITK_Rucksack,
    MITK_SubPack,
    MITK_ItemBox,
    MITK_Important,
    MITK_Buy,
    MITK_Equip,
};

