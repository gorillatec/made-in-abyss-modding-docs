#pragma once
#include "CoreMinimal.h"
// Transform is supplied by CoreMinimal.h
#include "GameplayTagContainer.h"
#include "MIAGA_SeekerBase.h"
#include "MIAPlayerForwardChargeInfo.h"
#include "MIAPlayerInterface.h"
#include "MIASeekerMeleeAttackInfo.h"
#include "MIAGA_PlayerBase.generated.h"

class AActor;
class AMIAPlayerBase;
class AMIATPSCameraBase;
class UGameplayTask;
class UMaterialInstanceDynamic;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_PlayerBase : public UMIAGA_SeekerBase, public IMIAPlayerInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    AMIAPlayerBase* RefPlayer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bWantUnequipHoldingItem;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bWantEquipHoldingItem;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bWantRestoreOthersItem;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bDisableMove;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bForceCloseRingMenu;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bKeepButtonPressedR2;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bEndAbilityWhenClosedRingMenu;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ReEquipDelayTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bDisableCancelAbilityDueToItemSwap;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bNotAllowEquip;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bSatietyCheck;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer AllowEquipItemTags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AnimPlayRate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bKeepJumpVelocityInAir;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float KeepJumpVelocityInAirDeceleration;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    AMIATPSCameraBase* RefPostprocessCamera;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UMaterialInstanceDynamic* RefPostprocessMaterial;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UGameplayTask* UpdateJumpVelocityTask;
    
public:
    UMIAGA_PlayerBase();

private:
    UFUNCTION(BlueprintCallable)
    void OnTick_UpdateJumpVelocity(float deltaTime);
    
protected:
    UFUNCTION(BlueprintCallable)
    void OnSkillStateChanged(int32 skillId, bool bUnlocked);
    
private:
    UFUNCTION(BlueprintCallable)
    void Internal_OnOpenedRingMenu();
    
    UFUNCTION(BlueprintCallable)
    void Internal_OnClosedRingMenu();
    
public:
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FTransform GetSequenceTargetPointTransform(const FString& targetPointName) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetReloadMotionPlayRate() const;
    
protected:
    UFUNCTION(BlueprintCallable)
    FMIAPlayerForwardChargeInfo CheckForwardChargeToTarget(AActor* TargetActor, const FMIASeekerMeleeAttackInfo& attackInfo, bool bOnlyRangeCheck);
    

    // Fix for true pure virtual functions not being implemented

public:
    // Non-reflected inputs normally supplied by the native activation path.
    int32 RingOpeningItemId = 0;
    FVector JumpVelocityAtActivation = FVector::ZeroVector;
    TOptional<FVector> DodgeStartLocation;
    TOptional<FVector> DodgeChargeLocation;
    bool bRingItemChanged = false;

protected:
    void RefreshRingItemActions();
    virtual void HandleRingItemChanged(bool bChanged) {}
};

