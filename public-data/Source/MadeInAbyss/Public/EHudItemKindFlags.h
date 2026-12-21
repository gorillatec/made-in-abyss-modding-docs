#pragma once
#include "CoreMinimal.h"
#include "EHudItemKindFlags.generated.h"

UENUM(BlueprintType)
enum class EHudItemKindFlags : uint8 {
    HIK_Weapon,
    HIK_Others,
    HIK_Bullet,
};

