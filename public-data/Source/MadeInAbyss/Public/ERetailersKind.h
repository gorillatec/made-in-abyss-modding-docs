#pragma once
#include "CoreMinimal.h"
#include "ERetailersKind.generated.h"

UENUM(BlueprintType)
enum class ERetailersKind : uint8 {
    RK_None,
    RK_ToolShop,
    RK_LaffyShop,
    RK_FleetCaravan,
};

