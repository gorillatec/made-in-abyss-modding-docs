#pragma once
#include "CoreMinimal.h"
#include "EDPadAssignFlags.generated.h"

UENUM(BlueprintType)
enum class EDPadAssignFlags : uint8 {
    PAD_LU,
    PAD_LD,
    PAD_LL,
    PAD_LR,
    Num,
};

