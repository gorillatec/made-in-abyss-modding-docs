#pragma once
#include "CoreMinimal.h"
#include "EItemDetailCategory.generated.h"

UENUM(BlueprintType)
enum class EItemDetailCategory : uint8 {
    IDC_Other,
    IDC_Weapon,
    IDC_Costume,
    IDC_Cuisine,
};

