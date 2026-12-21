#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "MIAFishingRodVoidDelegateDelegate.h"
#include "MIAHoldingItemBase.h"
#include "MIAHoldingItem_FishingRodInterface.h"
#include "Templates/SubclassOf.h"
#include "MIAHoldingItem_FishingRodBase.generated.h"

class AActor;
class AMIAFishSpawn;
class AMIAFishingFloatBase;
class UMIACableComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_FishingRodBase : public AMIAHoldingItemBase, public IMIAHoldingItem_FishingRodInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIACableComponent* FishingLineTopHand;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIACableComponent* FishingLineHandFloat;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIACableComponent* FishingLineFloatHook;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIACableComponent* FishingLineTopFloat;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIACableComponent* FishingLineForPiranha;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIACableComponent* FishingLineForPiranhaFloat;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<AActor> FloatActorClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<AActor> HookActorClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<AActor> HookedFishActorClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAFishingFloatBase* FloatActor;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAFishingRodVoidDelegate OnPulledHookSuccessDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAFishingRodVoidDelegate OnPulledHookFailDelegate;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AActor* HookActor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AActor* HookedFishActor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AActor* TmpHookedAIFishActor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<AMIAFishSpawn> RefSpawner;
    
public:
    AMIAHoldingItem_FishingRodBase(const FObjectInitializer& ObjectInitializer);

protected:
    UFUNCTION(BlueprintCallable)
    void OnEntryWaterSurface(const FVector& EntryPoint, const FRotator& surfaceRot);
    
private:
    UFUNCTION(BlueprintCallable)
    void OnClosedRingMenu();
    
public:
    UFUNCTION(BlueprintCallable)
    void Enabled(bool bEnable);
    
    UFUNCTION(BlueprintCallable)
    void Disabled(bool bDisable);
    

    // Fix for true pure virtual functions not being implemented

private:
    friend class UMIAGA_Player_FishingBase;
};

