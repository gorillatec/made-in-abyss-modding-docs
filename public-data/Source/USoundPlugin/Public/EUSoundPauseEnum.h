#pragma once
#include "CoreMinimal.h"
#include "EUSoundPauseEnum.generated.h"

UENUM(BlueprintType)
enum class EUSoundPauseEnum : uint8 {
    NONE,
    MUSIC,
    VOICE,
    SE = 4,
    VOWEL = 8,
    ALL = 255,
};

