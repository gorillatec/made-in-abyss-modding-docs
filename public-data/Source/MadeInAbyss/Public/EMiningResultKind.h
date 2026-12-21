#pragma once
#include "CoreMinimal.h"
#include "EMiningResultKind.generated.h"

UENUM(BlueprintType)
enum class EMiningResultKind : uint8 {
    MRK_Failure,
    MRK_Success,
    MRK_Perfect,
};

