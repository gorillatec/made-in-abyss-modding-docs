#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItem_DeviceBase.h"
#include "MIAHoldingItem_WhistleBase.generated.h"

class UMIAHoldingItemWhistleInfoSet;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_WhistleBase : public AMIAHoldingItem_DeviceBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAHoldingItemWhistleInfoSet* WhistleInfoSet;
    
    AMIAHoldingItem_WhistleBase(const FObjectInitializer& ObjectInitializer);

};

