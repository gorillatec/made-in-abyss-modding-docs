#pragma once
#include "CoreMinimal.h"
#include "EMIASeekerDyingAndDeathType.generated.h"

UENUM(BlueprintType)
enum class EMIASeekerDyingAndDeathType : uint8 {
    KnockdownLoop,
    KnockdownToStandup,
    KnockdownToDead,
    StandingToDead,
};

