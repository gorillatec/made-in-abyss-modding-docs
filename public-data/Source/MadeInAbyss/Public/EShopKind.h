#pragma once
#include "CoreMinimal.h"
#include "EShopKind.generated.h"

UENUM(BlueprintType)
enum class EShopKind : uint8 {
    SK_ToolShop,
    SK_LaffyShop,
    SK_FleetCaravan,
    SK_RelicAppraisalOffice,
};

