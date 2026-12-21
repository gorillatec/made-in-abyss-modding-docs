#pragma once
#include "CoreMinimal.h"
#include "EStatusActionItem.generated.h"

UENUM(BlueprintType)
enum class EStatusActionItem : uint8 {
    SAI_Cooking,
    SAI_Drink,
    SAI_Sleep,
    SAI_Excretion,
};

