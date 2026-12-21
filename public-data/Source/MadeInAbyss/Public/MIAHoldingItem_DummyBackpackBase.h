#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItemWithAsyncLoadBase.h"
#include "MIAHoldingItem_DummyBackpackBase.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_DummyBackpackBase : public AMIAHoldingItemWithAsyncLoadBase {
    GENERATED_BODY()
public:
    AMIAHoldingItem_DummyBackpackBase(const FObjectInitializer& ObjectInitializer);

};

