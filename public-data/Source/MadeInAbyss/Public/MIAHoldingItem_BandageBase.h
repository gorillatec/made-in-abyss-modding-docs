#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItem_TemporaryDeviceBase.h"
#include "MIAHoldingItem_BandageBase.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_BandageBase : public AMIAHoldingItem_TemporaryDeviceBase {
    GENERATED_BODY()
public:
    AMIAHoldingItem_BandageBase(const FObjectInitializer& ObjectInitializer);

};

