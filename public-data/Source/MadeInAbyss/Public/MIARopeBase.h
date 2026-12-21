#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "GameFramework/Actor.h"
#include "Templates/SubclassOf.h"
#include "MIARopeBase.generated.h"

class AMIAPullRope;
class UMIACableComponent;
class USceneComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIARopeBase : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIACableComponent* CableFirst;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIACableComponent* CableMiddle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIACableComponent* CableSecond;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bGrabbed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bUpdatedCableLocAndLen;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USceneComponent* AttachComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIACableComponent* AttachDummyRope;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float PerMaterialLength;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<AMIAPullRope> PullRopeClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAPullRope* PullRope;
    
    AMIARopeBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void UpdateTileMaterial();
    
    UFUNCTION(BlueprintCallable)
    void UpdateCableLocationAndLength();
    
    UFUNCTION(BlueprintCallable)
    void Setup(bool bNewSetup);
    
    UFUNCTION(BlueprintCallable)
    void SetUnusedRope(bool bNewSetup);
    
    UFUNCTION(BlueprintCallable)
    void SetProperLength(UMIACableComponent* cable);
    
    UFUNCTION(BlueprintCallable)
    void Remove(bool bImmediate);
    
    UFUNCTION(BlueprintCallable)
    void OnReleaseRope();
    
    UFUNCTION(BlueprintCallable)
    void OnCatchRope();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetStartEndLocation(UMIACableComponent* cable, FVector& outStartLoc, FVector& outEndLoc) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetFirstRopeLength() const;
    
    UFUNCTION(BlueprintCallable)
    void Enabled(bool bEnable);
    
    UFUNCTION(BlueprintCallable)
    void Disabled(bool bDisable);
    
    UFUNCTION(BlueprintCallable)
    void DetachFrom();
    
    UFUNCTION(BlueprintCallable)
    void AttachTo();
    
};

