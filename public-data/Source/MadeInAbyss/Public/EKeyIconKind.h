#pragma once
#include "CoreMinimal.h"
#include "EKeyIconKind.generated.h"

UENUM(BlueprintType)
enum class EKeyIconKind : uint8 {
    KIK_Hide,
    KIK_KeyWait,
    KIK_Auto,
    KIK_Fast,
};

