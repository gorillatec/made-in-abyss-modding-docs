#pragma once
#include "CoreMinimal.h"
#include "ECharaStatusKind.generated.h"

UENUM(BlueprintType)
enum class ECharaStatusKind : uint8 {
    CSK_Satiety,
    CSK_Stamina,
    CSK_Life,
};

