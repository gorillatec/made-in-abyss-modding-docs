#pragma once
#include "CoreMinimal.h"
#include "ESettingMotionKind.generated.h"

UENUM(BlueprintType)
enum class ESettingMotionKind : uint8 {
    SMK_Normal,
    SMK_Fatigue,
    SMK_Hot,
    SMK_Trembling,
    Num,
};

