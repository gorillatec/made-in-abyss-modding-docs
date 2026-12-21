#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "GameplayTagContainer.h"
#include "MIAGA_PlayerBase.h"
#include "MIARangedAttackInterface.h"
#include "Templates/SubclassOf.h"
#include "MIAGA_Player_AimBase.generated.h"

class AMIAHoldingItem_RangedWeaponBase;
class AMIAProjectileBase;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_AimBase : public UMIAGA_PlayerBase, public IMIARangedAttackInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAHoldingItem_RangedWeaponBase* RefWeapon;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float InitialSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MinSpreadDegree;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MaxSpreadDegree;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Crosshair_MaxSpreadUnit;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Crosshair_DecreaseSpreadTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CrosshairModifier_InputMove;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CrosshairModifier_TurnAxis;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CrosshairModifier_MouseAxis;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bAimDownSight;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bEnableCrosshairSpread;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector TargetLocation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector ActualTargetLocation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool PredictHitEnemy;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ParabolicHeightOffset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<AMIAProjectileBase> DefaultBulletClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector AimOffsetCenterLoc;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FRotator AimOffsetCenterRot;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FRotator AimOffsetPitchMinRot;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FRotator AimOffsetPitchMaxRot;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bWeaponBrokenEnd;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TSubclassOf<AMIAProjectileBase> BulletClass;
    
public:
    UMIAGA_Player_AimBase();

    UFUNCTION(BlueprintCallable)
    void UpdateTargetLocation();
    
    UFUNCTION(BlueprintCallable)
    void UpdateCrosshair(float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    void OnStateStarted(FGameplayTagContainer Tags, FGameplayTagContainer addedTags);
    
    UFUNCTION(BlueprintCallable)
    void OnStateEnded(FGameplayTagContainer Tags, FGameplayTagContainer removedTags);
    
    UFUNCTION(BlueprintCallable)
    void OnNockedArrow();
    
    UFUNCTION(BlueprintCallable)
    void OnActionAimStart_End();
    
    UFUNCTION(BlueprintCallable)
    void OnActionAimEnd_End();
    
    UFUNCTION(BlueprintCallable)
    void Firing();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_SetCrosshairPredictHit(bool bPredictHit);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_PlayFireMotion();
    
    UFUNCTION(BlueprintCallable)
    bool BP_OnTick(float deltaTime);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnReloadStart();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnReloadEnd();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnCrosshairStopped();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnCrosshairMoved();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnActionAimStart_End();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnActionAimEnd_End();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    float BP_GetCrosshairSpreadRate();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_CallCrosshairIncreaseSpread(float increaseAmount);
    

    // Fix for true pure virtual functions not being implemented
};

