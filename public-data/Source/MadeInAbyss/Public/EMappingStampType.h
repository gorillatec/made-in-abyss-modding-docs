#pragma once
#include "CoreMinimal.h"
#include "EMappingStampType.generated.h"

UENUM(BlueprintType)
enum class EMappingStampType : uint8 {
    MST_None,
    MST_Treasure,
    MST_Risk,
    MST_Safety,
    Num,
};

