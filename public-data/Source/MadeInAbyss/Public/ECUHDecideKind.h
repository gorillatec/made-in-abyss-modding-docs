#pragma once
#include "CoreMinimal.h"
#include "ECUHDecideKind.generated.h"

UENUM(BlueprintType)
enum class ECUHDecideKind : uint8 {
    Error,
    Receive,
    Cancel,
    Liquidate,
};

