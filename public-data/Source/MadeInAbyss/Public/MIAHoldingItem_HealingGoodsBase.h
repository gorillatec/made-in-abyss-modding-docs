#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItem_WithReuseTimeBase.h"
#include "MIAHoldingItem_HealingGoodsBase.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_HealingGoodsBase : public AMIAHoldingItem_WithReuseTimeBase {
    GENERATED_BODY()
public:
    AMIAHoldingItem_HealingGoodsBase(const FObjectInitializer& ObjectInitializer);

};

