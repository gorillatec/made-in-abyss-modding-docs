#pragma once
#include "CoreMinimal.h"
#include "ESubtractionMotionKind.generated.h"

UENUM(BlueprintType)
enum class ESubtractionMotionKind : uint8 {
    SBM_Wait,
    SBM_Walking,
    SBM_Climb,
    SBM_Rope,
    SBM_Jump,
    SBM_Avoidance,
    SBM_Attack,
    SBM_Damage,
};

