#pragma once
#include "CoreMinimal.h"
#include "ESupporterStateEnum.generated.h"

UENUM(BlueprintType)
enum class ESupporterStateEnum : uint8 {
    NONE,
    WAIT,
    FOLLOW,
    BATTLE,
    ZWALK,
};

