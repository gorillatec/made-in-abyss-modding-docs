#pragma once
#include "CoreMinimal.h"
#include "ESettingItemKind.generated.h"

UENUM(BlueprintType)
enum class ESettingItemKind : uint8 {
    SIK_Bullet,
    SIK_Arrow,
    SIK_Bait,
};

