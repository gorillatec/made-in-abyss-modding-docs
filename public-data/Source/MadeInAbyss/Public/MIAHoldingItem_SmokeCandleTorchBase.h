#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItem_GrenadeWeaponBase.h"
#include "MIASequenceInterface.h"
#include "MIAHoldingItem_SmokeCandleTorchBase.generated.h"

class UArrowComponent;
class UMIATimedDeviceComponent;
class UParticleSystemComponent;
class USphereComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_SmokeCandleTorchBase : public AMIAHoldingItem_GrenadeWeaponBase, public IMIASequenceInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UParticleSystemComponent* EffectParticle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UArrowComponent* EffectParticlePoint;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USphereComponent* EffectCollision;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName EffectParticleEmitterName;
    
    AMIAHoldingItem_SmokeCandleTorchBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void OnPreSelectRingPoint();
    
    UFUNCTION(BlueprintCallable)
    void OnExpired();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_StartEffectParticle(UMIATimedDeviceComponent* timedDevice);
    

    // Fix for true pure virtual functions not being implemented
};

