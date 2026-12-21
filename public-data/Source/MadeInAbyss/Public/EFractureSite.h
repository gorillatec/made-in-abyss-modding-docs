#pragma once
#include "CoreMinimal.h"
#include "EFractureSite.generated.h"

UENUM(BlueprintType)
enum class EFractureSite : uint8 {
    FSB_Arm,
    FSB_Leg,
    Num,
};

