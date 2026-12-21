#pragma once
#include "CoreMinimal.h"
#include "EMsgWinOption.generated.h"

UENUM(BlueprintType)
enum class EMsgWinOption : uint8 {
    MWO_NONE,
    MWO_NotAnime,
    MWO_BlockDisplay,
    MWO_Async = 4,
};

