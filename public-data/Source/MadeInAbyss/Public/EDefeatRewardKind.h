#pragma once
#include "CoreMinimal.h"
#include "EDefeatRewardKind.generated.h"

UENUM(BlueprintType)
enum class EDefeatRewardKind : uint8 {
    DRK_None,
    DRK_Explorer,
    DRK_InterDevice,
};

