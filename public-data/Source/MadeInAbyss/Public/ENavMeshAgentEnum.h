#pragma once
#include "CoreMinimal.h"
#include "ENavMeshAgentEnum.generated.h"

UENUM(BlueprintType)
enum class ENavMeshAgentEnum : uint8 {
    HUMAN,
    SMALL,
    MEDIUM,
    LARGE,
};

