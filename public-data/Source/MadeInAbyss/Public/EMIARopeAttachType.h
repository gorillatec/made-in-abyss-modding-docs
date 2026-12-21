#pragma once
#include "CoreMinimal.h"
#include "EMIARopeAttachType.generated.h"

UENUM(BlueprintType)
enum class EMIARopeAttachType : uint8 {
    Belay,
    LeftHand,
    TypeMax,
};

