#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItemBase.h"
#include "MIAHoldingItem_WithReuseTimeBase.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_WithReuseTimeBase : public AMIAHoldingItemBase {
    GENERATED_BODY()
public:
    AMIAHoldingItem_WithReuseTimeBase(const FObjectInitializer& ObjectInitializer);

};

