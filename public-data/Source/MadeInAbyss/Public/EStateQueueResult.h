#pragma once
#include "CoreMinimal.h"
#include "EStateQueueResult.generated.h"

UENUM(BlueprintType)
enum class EStateQueueResult : uint8 {
    Unknown,
    Success,
    Failed,
};

