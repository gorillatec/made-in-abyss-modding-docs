#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItemWithAsyncLoadBase.h"
#include "MIAHoldingItem_DeviceInterface.h"
#include "MIAHoldingItem_DeviceBase.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_DeviceBase : public AMIAHoldingItemWithAsyncLoadBase, public IMIAHoldingItem_DeviceInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bCanUse;
    
    AMIAHoldingItem_DeviceBase(const FObjectInitializer& ObjectInitializer);


    // Fix for true pure virtual functions not being implemented
};

