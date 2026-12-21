#pragma once
#include "CoreMinimal.h"
#include "EMapScreenZoom.generated.h"

UENUM(BlueprintType)
enum class EMapScreenZoom : uint8 {
    MSZ_Up,
    MSZ_Normal,
    MSZ_Long,
};

