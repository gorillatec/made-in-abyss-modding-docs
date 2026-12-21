#pragma once
#include "CoreMinimal.h"
#include "EMIAPartsMeshVisibilityPartsType.h"
#include "MIAHoldingItem_WithReuseTimeBase.h"
#include "MIAHoldingItem_GasBallBase.generated.h"

class UAudioComponent;
class UParticleSystem;
class UParticleSystemComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_GasBallBase : public AMIAHoldingItem_WithReuseTimeBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UParticleSystem* ParticleTemplate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UAudioComponent* RefAudioComp;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UParticleSystemComponent* SpawnedParticle;
    
public:
    AMIAHoldingItem_GasBallBase(const FObjectInitializer& ObjectInitializer);

private:
    UFUNCTION(BlueprintCallable)
    void ReattachParticle();
    
    UFUNCTION(BlueprintCallable)
    void OnParticleFinished(UParticleSystemComponent* particle);
    
    UFUNCTION(BlueprintCallable)
    void OnChangedVisibilityParts(EMIAPartsMeshVisibilityPartsType Type, bool onoff);
    
public:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnUsed();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnExpired();
    
};

