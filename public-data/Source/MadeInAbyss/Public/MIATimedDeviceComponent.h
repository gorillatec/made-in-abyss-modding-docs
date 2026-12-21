#pragma once
#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "MIASequenceInterface.h"
#include "MIATimedDeviceOnStartedDelegateDelegate.h"
#include "MIATimedDeviceVoidDelegateDelegate.h"
#include "Templates/SubclassOf.h"
#include "MIATimedDeviceComponent.generated.h"

class AMIASmokeCandleTorchSEActor;
class UMIATimedDeviceComponent;
class UParticleSystem;
class UParticleSystemComponent;
class USceneComponent;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIATimedDeviceComponent : public UActorComponent, public IMIASequenceInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DurationTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float RemainTime;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIATimedDeviceOnStartedDelegate OnStartedDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIATimedDeviceVoidDelegate OnExpiredDelegate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UParticleSystem* ActivatedParticleTemplate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<AMIASmokeCandleTorchSEActor> SEActorClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 PlaySEId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bTransferred;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UParticleSystemComponent* ActivatedParticleComp;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIASmokeCandleTorchSEActor* SpawnedSEActor;
    
    UMIATimedDeviceComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    UParticleSystemComponent* Start(UMIATimedDeviceComponent* takeOverTimedDevice, USceneComponent* AttachToComponent, bool bSwitchOn, bool bTakeOverHideFlag);
    
    UFUNCTION(BlueprintCallable)
    void Reset();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsExpired() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsActivated() const;
    
    UFUNCTION(BlueprintCallable)
    void ForceExpired();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanUse() const;
    

    // Fix for true pure virtual functions not being implemented
};

