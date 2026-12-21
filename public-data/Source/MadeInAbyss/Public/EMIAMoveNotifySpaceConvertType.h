#pragma once
#include "CoreMinimal.h"
#include "EMIAMoveNotifySpaceConvertType.generated.h"

UENUM()
enum class EMIAMoveNotifySpaceConvertType : int32 {
    Local,
    Camera,
    Target,
};

