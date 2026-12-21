#pragma once
#include "CoreMinimal.h"
#include "EMIAANS_LyingPosCorrection_UpdateAttitudeMode.generated.h"

UENUM(BlueprintType)
enum class EMIAANS_LyingPosCorrection_UpdateAttitudeMode : uint8 {
    None,
    Update,
    Restore,
    UpdateAndRestore,
};

