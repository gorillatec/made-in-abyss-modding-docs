#pragma once
#include "CoreMinimal.h"
#include "EMIASeekerJumpType.generated.h"

UENUM(BlueprintType)
enum class EMIASeekerJumpType : uint8 {
    VerticalJump,
    LongJump,
    LockOnForwardJump,
    LockOnBackJump,
    LockOnLeftJump,
    LockOnRightJump,
};

