#pragma once
#include "CoreMinimal.h"
#include "EExEventType.generated.h"

UENUM(BlueprintType)
enum class EExEventType : uint8 {
    UNKNOWN,
    TAKING,
    SYNTHESIZED,
    QUEST_UPDATE,
    QUEST_CLEAR,
    BAKED_FECES,
    TUTORIAL,
};

