#pragma once
#include "CoreMinimal.h"
#include "ESortWinCategory.generated.h"

UENUM(BlueprintType)
enum class ESortWinCategory : uint8 {
    SWC_Refine,
    SWC_SortKind,
    SWC_SortOrder,
    SWC_Decide,
};

