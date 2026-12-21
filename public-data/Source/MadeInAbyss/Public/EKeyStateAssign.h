#pragma once
#include "CoreMinimal.h"
#include "EKeyStateAssign.generated.h"

UENUM(BlueprintType)
enum class EKeyStateAssign : uint8 {
    PAD_LU,
    PAD_LD,
    PAD_LL,
    PAD_LR,
    PAD_OK,
    PAD_CANCEL,
    PAD_RL,
    PAD_RU,
    PAD_L1,
    PAD_R1,
    PAD_L2,
    PAD_R2,
    PAD_L3,
    PAD_R3,
    PAD_SELECT,
    PAD_START,
};

