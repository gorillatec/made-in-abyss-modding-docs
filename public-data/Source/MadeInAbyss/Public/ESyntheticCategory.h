#pragma once
#include "CoreMinimal.h"
#include "ESyntheticCategory.generated.h"

UENUM(BlueprintType)
enum class ESyntheticCategory : uint8 {
    SC_Weapon,
    SC_Bullet,
    SC_Cuisine,
    SC_Tool,
    SC_Clothes,
    Num,
};

