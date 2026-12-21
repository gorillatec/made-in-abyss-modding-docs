#pragma once
#include "CoreMinimal.h"
#include "EEnemySeKind.generated.h"

UENUM(BlueprintType)
enum class EEnemySeKind : uint8 {
    FOOTSTEP,
    ROAR,
    DEAD,
    BODY_FALL,
    DAMAGE_BLOW,
    DAMAGE_SHOOTING,
    ACTION,
    ATTACK,
};

