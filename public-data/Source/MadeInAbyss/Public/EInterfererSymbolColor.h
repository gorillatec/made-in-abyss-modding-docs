#pragma once
#include "CoreMinimal.h"
#include "EInterfererSymbolColor.generated.h"

UENUM(BlueprintType)
enum class EInterfererSymbolColor : uint8 {
    ISC_Hide,
    ISC_Green,
    ISC_Red,
    ISC_Blue,
    ISC_Purple,
};

