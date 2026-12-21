#pragma once
#include "CoreMinimal.h"
#include "EGimmickSignificanceLevel.generated.h"

UENUM(BlueprintType)
enum class EGimmickSignificanceLevel : uint8 {
    None,
    Low,
    Middle,
    High,
    Num,
};

