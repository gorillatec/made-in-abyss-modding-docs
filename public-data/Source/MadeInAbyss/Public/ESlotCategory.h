#pragma once
#include "CoreMinimal.h"
#include "ESlotCategory.generated.h"

UENUM(BlueprintType)
enum class ESlotCategory : uint8 {
    SCA_None,
    SCA_Weapon,
    SCA_Others,
};

