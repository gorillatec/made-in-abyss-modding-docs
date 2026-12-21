#pragma once
#include "CoreMinimal.h"
#include "ESelectItemKind.generated.h"

UENUM(BlueprintType)
enum class ESelectItemKind : uint8 {
    SIK_None,
    SIK_Carry,
    SIK_Costume,
    SIK_Accessory,
};

