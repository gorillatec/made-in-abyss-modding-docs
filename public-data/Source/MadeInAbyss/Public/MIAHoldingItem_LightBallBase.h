#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItem_SmokeCandleTorchBase.h"
#include "MIAHoldingItem_LightBallBase.generated.h"

class UPointLightComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_LightBallBase : public AMIAHoldingItem_SmokeCandleTorchBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UPointLightComponent* PointLightComponent;
    
    AMIAHoldingItem_LightBallBase(const FObjectInitializer& ObjectInitializer);

};

