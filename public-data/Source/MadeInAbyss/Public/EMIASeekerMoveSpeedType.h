#pragma once
#include "CoreMinimal.h"
#include "EMIASeekerMoveSpeedType.generated.h"

UENUM(BlueprintType)
enum class EMIASeekerMoveSpeedType : uint8 {
    Normal,
    Overweight,
    LockOn,
    InjuredArm,
    InjuredLeg,
    Watching,
    Dash,
    MiddleWaist,
    GunAim,
    BowAim,
    BowAimOffset,
    ClimbWall_Normal,
    ClimbWall_InjuredLeg,
    ClimbWall_InjuredArm,
    ClimbWall_InjuredBoth,
    Rope_Normal,
    Rope_InjuredLeg,
    Rope_InjuredArm,
    Rope_InjuredBoth,
    None,
};

