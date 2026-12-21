#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItem_DeviceBase.h"
#include "MIAHoldingItem_TemporaryDeviceBase.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_TemporaryDeviceBase : public AMIAHoldingItem_DeviceBase {
    GENERATED_BODY()
public:
    AMIAHoldingItem_TemporaryDeviceBase(const FObjectInitializer& ObjectInitializer);

};

