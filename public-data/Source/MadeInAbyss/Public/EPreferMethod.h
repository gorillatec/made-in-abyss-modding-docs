#pragma once
#include "CoreMinimal.h"
#include "EPreferMethod.generated.h"

UENUM(BlueprintType)
enum class EPreferMethod : uint8 {
    PME_Unset,
    PME_None,
    PME_Boil,
    PME_Bake,
};

