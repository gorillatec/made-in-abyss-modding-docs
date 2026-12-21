#pragma once
#include "CoreMinimal.h"
#include "EItemEquipKind.generated.h"

UENUM(BlueprintType)
enum class EItemEquipKind : uint8 {
    IEK_Carry,
    IEK_Clothes,
    IEK_Accessory,
    IEK_Other,
};

