#pragma once
#include "CoreMinimal.h"
#include "EDeathType.generated.h"

UENUM(BlueprintType)
enum class EDeathType : uint8 {
    UNKNOWN,
    ENEMY_DAMAGE,
    GIMMICK_DAMAGE,
    ABYSS_CURSE,
    FALLING,
    PHYSIOLOGY,
    ENEMY_ATTACK_IN_SLEEP,
};

