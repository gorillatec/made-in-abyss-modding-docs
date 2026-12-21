#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "GameFramework/Actor.h"
#include "MIAFishingFloatEntlyWaterSurfaceDelegateDelegate.h"
#include "MIAFishingFloatBase.generated.h"

class UProjectileMovementComponent;
class USceneComponent;
class USkeletalMeshComponent;
class USphereComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAFishingFloatBase : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USceneComponent* Root;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USkeletalMeshComponent* FloatMesh;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UProjectileMovementComponent* ProjectileMovement;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USphereComponent* CollisionComp;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAFishingFloatEntlyWaterSurfaceDelegate OnEntryWaterSurfaceDelegate;
    
    AMIAFishingFloatBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void StopFloatHook();
    
    UFUNCTION(BlueprintCallable)
    void Enabled(bool bEnable);
    
    UFUNCTION(BlueprintCallable)
    void Disabled(bool bDisable);
    
    UFUNCTION(BlueprintCallable)
    void CastFloatHook(const FVector& launchVec, float launchVel, float targetHeight);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_PlayFailed();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnEntryWaterSurface(const FVector& EntryPoint, const FRotator& entryRotation);
    
};

