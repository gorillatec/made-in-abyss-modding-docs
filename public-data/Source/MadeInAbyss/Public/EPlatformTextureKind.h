#pragma once
#include "CoreMinimal.h"
#include "EPlatformTextureKind.generated.h"

UENUM(BlueprintType)
enum class EPlatformTextureKind : uint8 {
    PTK_PS4,
    PTK_Switch,
    PTK_PC,
};

