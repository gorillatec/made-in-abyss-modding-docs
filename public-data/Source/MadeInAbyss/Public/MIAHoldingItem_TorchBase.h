#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItem_SmokeCandleTorchBase.h"
#include "MIAHoldingItem_TorchBase.generated.h"

class AUCelEnvLightActor;
class UPointLightComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_TorchBase : public AMIAHoldingItem_SmokeCandleTorchBase {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UPointLightComponent* RefPointLightComp;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<AUCelEnvLightActor*> RefEnvLightActors;
    
public:
    AMIAHoldingItem_TorchBase(const FObjectInitializer& ObjectInitializer);

};

