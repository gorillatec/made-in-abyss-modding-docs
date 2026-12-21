#pragma once
#include "CoreMinimal.h"
#include "EMenuActionKind.generated.h"

UENUM(BlueprintType)
enum class EMenuActionKind : uint8 {
    MAK_None,
    MAK_UseItem,
    MAK_Sleep,
    MAK_Excretion,
    MAK_Cooking,
};

