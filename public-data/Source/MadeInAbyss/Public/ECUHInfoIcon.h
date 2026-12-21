#pragma once
#include "CoreMinimal.h"
#include "ECUHInfoIcon.generated.h"

UENUM(BlueprintType)
enum class ECUHInfoIcon : uint8 {
    CII_Receive,
    CII_Clear,
    CII_Hide,
};

