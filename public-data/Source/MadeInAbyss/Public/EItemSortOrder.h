#pragma once
#include "CoreMinimal.h"
#include "EItemSortOrder.generated.h"

UENUM(BlueprintType)
enum class EItemSortOrder : uint8 {
    ISO_Ascending,
    ISO_Descending,
    Num,
};

