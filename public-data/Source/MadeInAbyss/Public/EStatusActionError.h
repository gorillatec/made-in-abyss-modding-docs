#pragma once
#include "CoreMinimal.h"
#include "EStatusActionError.generated.h"

UENUM(BlueprintType)
enum class EStatusActionError : uint8 {
    SAE_None,
    SAE_Generic,
};

