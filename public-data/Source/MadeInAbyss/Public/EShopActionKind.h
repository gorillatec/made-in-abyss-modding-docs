#pragma once
#include "CoreMinimal.h"
#include "EShopActionKind.generated.h"

UENUM(BlueprintType)
enum class EShopActionKind : uint8 {
    SAK_Buy,
    SAK_Sell,
};

