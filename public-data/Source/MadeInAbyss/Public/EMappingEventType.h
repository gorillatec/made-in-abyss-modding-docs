#pragma once
#include "CoreMinimal.h"
#include "EMappingEventType.generated.h"

UENUM(BlueprintType)
enum class EMappingEventType : uint8 {
    MET_None,
    MET_MainEvent,
    MET_SubEvent,
    Num,
};

