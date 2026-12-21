#pragma once
#include "CoreMinimal.h"
#include "EMIADamageResultEnum.generated.h"

UENUM(BlueprintType)
enum class EMIADamageResultEnum : uint8 {
    Damaged,
    Deaded,
    NoDamaged,
};

