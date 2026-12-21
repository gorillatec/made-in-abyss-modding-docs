#pragma once
#include "CoreMinimal.h"
#include "EMonsFractureSite.generated.h"

UENUM(BlueprintType)
enum class EMonsFractureSite : uint8 {
    MFS_None,
    MFS_Arm,
    MFS_Leg,
    Num,
};

