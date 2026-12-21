#pragma once
#include "CoreMinimal.h"
#include "EMIAHoldingItemMontageType.generated.h"

UENUM(BlueprintType)
enum class EMIAHoldingItemMontageType : uint8 {
    Normal,
    ClimbWall,
    Rope,
    RopeAir,
};

