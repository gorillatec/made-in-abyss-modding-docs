#pragma once
#include "CoreMinimal.h"
#include "EMenuCostumeSubProcess.generated.h"

UENUM(BlueprintType)
enum class EMenuCostumeSubProcess : uint8 {
    MCSP_ChangeCostume,
    MCSP_Accessory,
    MCSP_CostumeSet,
    MCSP_Other,
};

