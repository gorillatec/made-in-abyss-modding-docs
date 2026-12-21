#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItem_DeviceBase.h"
#include "MIAHoldingItem_HeadLightBase.generated.h"

class AUCelEnvLightActor;
class UPointLightComponent;
class USpotLightComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_HeadLightBase : public AMIAHoldingItem_DeviceBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float SpotLightLimitAngleMin;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float SpotLightLimitAngleMax;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    USpotLightComponent* RefSpotLightNormal;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    USpotLightComponent* RefSpotLightClimbing;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UPointLightComponent* RefPointLight;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    AUCelEnvLightActor* RefUCelEnvLightActor;
    
public:
    AMIAHoldingItem_HeadLightBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void OnStateClimbing_Start();
    
    UFUNCTION(BlueprintCallable)
    void OnStateClimbing_End();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnStateClimbing_Start();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnStateClimbing_End();
    
};

