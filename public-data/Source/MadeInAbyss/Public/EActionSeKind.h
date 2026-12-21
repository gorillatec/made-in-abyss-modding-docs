#pragma once
#include "CoreMinimal.h"
#include "EActionSeKind.generated.h"

UENUM(BlueprintType)
enum class EActionSeKind : uint8 {
    ACTION_MOVE,
    ACTION_ROPE,
    ACTION_ITEM,
    ACTION_DAMAGE,
    ACTION_WEAPON,
    ACTION_GIMMICK,
    ACTION_WHISTLE,
    ACTION_REG,
};

