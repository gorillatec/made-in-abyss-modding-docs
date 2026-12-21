#pragma once
#include "CoreMinimal.h"
#include "EButtonTextureKind.generated.h"

UENUM(BlueprintType)
enum class EButtonTextureKind : uint8 {
    BTK_PS4,
    BTK_Switch,
    BTK_PC,
    BTK_Keyboard,
    BTK_Unset,
};

