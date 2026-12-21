#pragma once
#include "CoreMinimal.h"
#include "EDPadAssign.generated.h"

UENUM(BlueprintType)
enum class EDPadAssign : uint8 {
    None,
    PAD_LU,
    PAD_LD,
    PAD_LL,
    PAD_LR,
};

