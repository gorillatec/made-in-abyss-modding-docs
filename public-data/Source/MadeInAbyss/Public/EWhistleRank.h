#pragma once
#include "CoreMinimal.h"
#include "EWhistleRank.generated.h"

UENUM(BlueprintType)
enum class EWhistleRank : uint8 {
    WR_None,
    WR_Bell,
    WR_Red,
    WR_Blue,
    WR_Moon,
    WR_Black,
    WR_White,
};

