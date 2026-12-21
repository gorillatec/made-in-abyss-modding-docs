#pragma once
#include "CoreMinimal.h"
#include "EItemSortKind.generated.h"

UENUM(BlueprintType)
enum class EItemSortKind : uint8 {
    ISK_Possession,
    ISK_Weight,
    ISK_Grade,
    ISK_WeaponKind,
    ISK_ClothesKind,
    ISK_AcceSlot,
    ISK_Attack,
    ISK_Defense,
    ISK_RcyHealth,
    ISK_RcyHunger,
    ISK_RcyStamina,
    Num,
    ISK_Kind,
    ISK_SortId,
};

