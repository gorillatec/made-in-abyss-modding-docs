#pragma once
#include "CoreMinimal.h"
#include "EMIACautionEnum.generated.h"

UENUM(BlueprintType)
enum class EMIACautionEnum : uint8 {
    None,
    Sub,
    Main,
};

