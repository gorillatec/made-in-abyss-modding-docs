#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "MIAGA_PlayerBase.h"
#include "Templates/SubclassOf.h"
#include "MIAGA_Player_FishingBase.generated.h"

class AActor;
class AMIAFishSpawn;
class AMIAFishingArea;
class AMIAGimmickBase;
class AMIAHoldingItem_FishingRodBase;
class UForceFeedbackEffect;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_FishingBase : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAGimmickBase* RefGimmick;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAFishingArea* RefFishingArea;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAFishSpawn* RefSpawner;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAHoldingItem_FishingRodBase* RefFishingRod;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector CastPointLocation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector FilletPointLocation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<AActor> FishOnGroundActorClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UForceFeedbackEffect* FFB_FishOn;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UForceFeedbackEffect* FFB_Fighting;
    
    UMIAGA_Player_FishingBase();

protected:
    UFUNCTION(BlueprintCallable)
    void OnPulledHookSuccess();
    
    UFUNCTION(BlueprintCallable)
    void OnPulledHookFail();
    
    UFUNCTION(BlueprintCallable)
    void OnItemBroken();
    
public:
    UFUNCTION(BlueprintCallable)
    void OnEntryWaterSurface(const FVector& EntryPoint, const FRotator& surfaceRot);
    
    UFUNCTION(BlueprintCallable)
    void OnEndPlayGotFish();
    
    UFUNCTION(BlueprintCallable)
    void OnEndPlayFishOn();
    
    UFUNCTION(BlueprintCallable)
    void OnEndPlayFailed();
    
    UFUNCTION(BlueprintCallable)
    void OnEndPlayCatchFish();
    
    UFUNCTION(BlueprintCallable)
    void OnEndPlayCastHookFailed();
    
    UFUNCTION(BlueprintCallable)
    void OnEndPlayCastHook();
    
    UFUNCTION(BlueprintCallable)
    void OnEndMoveToFishingPoint();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetCastStartLocationAndRotation(FVector& OutLocation, FRotator& OutRotation) const;
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_PlayPiranhaSequence();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_PlayGotFish();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_PlayFishOn();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_PlayFailed();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_PlayCatchFish();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_PlayCastHookFailed();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_PlayCastHook();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnHitWaterSurface(const FVector& Point, const FRotator& surfaceRot);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnExitWaterSurface(const FVector& Point, const FRotator& surfaceRot, bool bSuccess);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnEntryWaterSurface(const FVector& EntryPoint, const FRotator& surfaceRot);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnEndPiranhaSequence();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnEndCutscene();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_MoveToFishingPoint();

public:
    FVector WaterEntryPoint = FVector::ZeroVector;
    FRotator WaterEntryRotation = FRotator::ZeroRotator;
    bool bFishingItemBroken = false;
    bool bConsumeRodDurability = false;
    TWeakObjectPtr<AActor> FishingPointActor;
};

