#pragma once
#include "CoreMinimal.h"
#include "EMIAPlayerRopeMontageType.generated.h"

UENUM(BlueprintType)
enum class EMIAPlayerRopeMontageType : uint8 {
    StartTop,
    StartBottom,
    AirStartBottom,
    EndTop,
    EndBottom,
    AirEndBottom,
    SetRope,
    RemoveRopeTop,
    RemoveRopeBottom,
    JumpFastDownWall,
    JumpFastDownAir,
    JumpHop,
};

