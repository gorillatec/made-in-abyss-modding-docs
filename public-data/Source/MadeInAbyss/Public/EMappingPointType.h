#pragma once
#include "CoreMinimal.h"
#include "EMappingPointType.generated.h"

UENUM(BlueprintType)
enum class EMappingPointType : uint8 {
    MPT_None,
    MPT_MapChange,
    MPT_MapEntrance,
    MPT_MainEvent,
    MPT_SubEvent,
    MPT_Stamp,
    Num,
};

