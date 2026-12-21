#pragma once
#include "CoreMinimal.h"
#include "ERingAsixKind.generated.h"

UENUM(BlueprintType)
enum class ERingAsixKind : uint8 {
    RAK_LStick,
    RAK_RStick,
    RAK_Mouse,
};

