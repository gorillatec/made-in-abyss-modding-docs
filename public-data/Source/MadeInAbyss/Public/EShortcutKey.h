#pragma once
#include "CoreMinimal.h"
#include "EShortcutKey.generated.h"

UENUM(BlueprintType)
enum class EShortcutKey : uint8 {
    SCK_Up,
    SCK_Left,
    SCK_Down,
    SCK_Right,
    Num,
};

