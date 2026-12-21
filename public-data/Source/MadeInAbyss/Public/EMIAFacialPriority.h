#pragma once
#include "CoreMinimal.h"
#include "EMIAFacialPriority.generated.h"

UENUM(BlueprintType)
enum class EMIAFacialPriority : uint8 {
    Normal,
    Normal1,
    Normal2,
    Event,
    Event1,
    Injured,
    Event2,
    Curse,
    Damage,
    Damage1,
    Damage2,
};

