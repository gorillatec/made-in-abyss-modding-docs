#pragma once
#include "CoreMinimal.h"
#include "EPreferTaste.generated.h"

UENUM(BlueprintType)
enum class EPreferTaste : uint8 {
    PT_Unset,
    PT_None,
    PT_Spicy,
    PT_Hot,
    PT_Sweet,
};

