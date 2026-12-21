#pragma once
#include "CoreMinimal.h"
#include "EWidgetAsixKind.generated.h"

UENUM(BlueprintType)
enum class EWidgetAsixKind : uint8 {
    WAK_LStick,
    WAK_RStick,
    WAK_Mouse,
};

