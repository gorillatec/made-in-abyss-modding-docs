#pragma once
#include "CoreMinimal.h"
#include "UObject/SoftObjectPath.h"
// Vector is supplied by CoreMinimal.h
#include "GameplayTagContainer.h"
#include "EMIAComboAttackType.h"
#include "EMIADamageReactType.h"
#include "EMIAEvadeType.h"
#include "EMIASeekerDyingAndDeathType.h"
#include "EMIASeekerFallDamageType.h"
#include "EMIASeekerJumpStateType.h"
#include "EMIASeekerLayeredBlendType.h"
#include "MIACauseOfDeath.h"
#include "MIAHoldingItemInterface.h"
#include "MIAHoldingItemProjectileInfo.h"
#include "MIASeekerAimAnimSet.h"
#include "MIASeekerAttackParam.h"
#include "MIASeekerBoolDelegateDelegate.h"
#include "MIASeekerComboStartDelegateDelegate.h"
#include "MIASeekerInterface.h"
#include "MIASeekerLoadedLayeredBlend.h"
#include "MIASeekerLoadedLayeredBlendInfo.h"
#include "MIASeekerLockOnMoveStatus.h"
#include "MIASeekerMeleeAttackInfo.h"
#include "MIASeekerNPCBase.h"
#include "MIASeekerVoidDelegateDelegate.h"
#include "MIASeekerComboInfo.h"
#include "MIASeekerJumpIndividualInfo.h"
#include "MIASeekerBase.generated.h"

class AActor;
class UAnimMontage;
class UMIABloodyExpressionComponent;
class UMIACompositeSettingInfoSet;
class UMIADamageTypeBase;
class UMIAFacialManagerComponent;
class UMIAHoldingItemManagerComponent;
class UMIAModularCharacterComponent;
class UMIASeekerComboInfoSet;
class UMIASeekerDamageReactInfoSet;
class UMIASeekerDyingAndDeathInfoSet;
class UMIASeekerEvadeInfoSet;
class UMIASeekerJumpInfoSet;
class UMIASeekerLayeredBlendInfoSet;
class UMIASeekerLockOnInfoSet;
class UMIASeekerMeleeAttackInfoSet;
class UMIASeekerMeleeAttackMontageInfoSet;
class UMIASeekerMiddleWaistInfoSet;
class UMIASeekerMovementParamSet;
class UMIASeekerRangedAttackInfoSet;
class UMIAWaterSurfaceEffectComponent;
class UPrimitiveComponent;
class UUSoundVowelComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIASeekerBase : public AMIASeekerNPCBase, public IMIAHoldingItemInterface, public IMIASeekerInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnStateLockOnStartDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnStateLockOnEndDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnStateAiming_StartDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnStateAiming_EndDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnActionAimStart_StartDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnActionAimStart_EndDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnActionAimEnd_StartDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnActionAimEnd_EndDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnStateThrowing_StartDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnStateThrowing_EndDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnStateClimbing_StartDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnStateClimbing_EndDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerComboStartDelegate OnComboStartDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnComboEndDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnComboMotionPlayStartDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnComboMotionPlayEndDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerBoolDelegate OnChangeEquippingBackpackDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnPostBeginPlayDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnAttackedDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnAilmentChangeStateDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerVoidDelegate OnUpdatedMaxWalkSpeedDelegate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DamageReactRateThresholdSmall;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DamageReactRateThresholdMidium;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DamageKnockbackSmall;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DamageKnockbackMidium;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DamageKnockbackLarge;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSoftObjectPath SettingInfoSetPath;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerMovementParamSet* MovementParamSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerMeleeAttackInfoSet* MeleeAttackInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerMeleeAttackMontageInfoSet* MeleeAttackMontageInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerRangedAttackInfoSet* RangedAttackInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerComboInfoSet* ComboInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerDamageReactInfoSet* DamageReactInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerDyingAndDeathInfoSet* DyingAndDeathInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerEvadeInfoSet* EvadeInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerLayeredBlendInfoSet* LayeredBlendInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerJumpInfoSet* JumpInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerLockOnInfoSet* LockOnInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerMiddleWaistInfoSet* MiddleWaistInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerAimAnimSet> AimAnims;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bFullCharged;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bEquippingBackpack;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAHoldingItemManagerComponent* HoldingItemManagerComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAModularCharacterComponent* ModularCharacterComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAFacialManagerComponent* FacialManagerComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAWaterSurfaceEffectComponent* WaterSurfaceEffectComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIABloodyExpressionComponent* BloodyExpressionComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UUSoundVowelComponent* USoundVowelComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float KnockbackLaunchPower;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIgnoreKnockback;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<AActor> LockOnTarget;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<AActor> ComboTarget;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float NearDeathRate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIASeekerFallDamageType CurrentFallDamageType;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float BindTimeByFootholdTrap;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float BindTimeBySpidersThreadTrap;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 BloodSplashEffectNumMax;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float NearDeathEffectDurationTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DetrimentalEffectDamageLimitScale;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<AActor> CurrentComboTarget;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIACompositeSettingInfoSet* SettingInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    FMIASeekerLoadedLayeredBlendInfo LoadedLayeredBlendInfo;
    
    AMIASeekerBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void UpdateJumpStatus();
    
    UFUNCTION(BlueprintCallable)
    void UpdateFallDamageType();
    
    UFUNCTION(BlueprintCallable)
    void StopLayeredBlendMontage(EMIASeekerLayeredBlendType BlendType);
    
    UFUNCTION(BlueprintCallable)
    void SetFallDamageType(EMIASeekerFallDamageType Type);
    
    UFUNCTION(BlueprintCallable)
    void SetCurrentDamageReactType(EMIADamageReactType Type);
    
    UFUNCTION(BlueprintCallable)
    bool RemoveGameplayTagWithNotifyToAnimBP(FGameplayTag Tag);
    
    UFUNCTION(BlueprintCallable)
    void OnStateAiming_Start();
    
    UFUNCTION(BlueprintCallable)
    void OnStateAiming_End();
    
    UFUNCTION(BlueprintCallable)
    void OnJumpStart();
    
    UFUNCTION(BlueprintCallable)
    void OnJumpEnd();
    
    UFUNCTION(BlueprintCallable)
    void OnComboStart(EMIAComboAttackType attackType);
    
    UFUNCTION(BlueprintCallable)
    void OnComboMotionPlayStart();
    
    UFUNCTION(BlueprintCallable)
    void OnComboMotionPlayEnd();
    
    UFUNCTION(BlueprintCallable)
    void OnComboEnd(bool bEnableFootIK);
    
    UFUNCTION(BlueprintCallable)
    void OnChangedWeight();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsValidCurrentCombo() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsOnFloor() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsNearDeath() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsExistNextCombo() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsCurrentComboHit() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsComboEnd() const;
    
    UFUNCTION(BlueprintCallable)
    FMIASeekerAttackParam GetNextMeleeAttackParam();
    
    UFUNCTION(BlueprintCallable)
    FMIASeekerLoadedLayeredBlend GetLoadedLayeredBlend_Implementation(const FGameplayTag& ItemTag);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UAnimMontage* GetEvadeMontage(EMIAEvadeType evadeType, bool IsInAir) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UAnimMontage* GetDyingAndDeathMontage(EMIASeekerDyingAndDeathType Type) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FMIASeekerMeleeAttackInfo GetCurrentMeleeAttackInfo(EMIAComboAttackType firstAttackType) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FMIASeekerLockOnMoveStatus GetCurrentLockOnMoveStatus() const;
    
    UFUNCTION(BlueprintCallable)
    FMIASeekerLoadedLayeredBlend GetCurrentLoadedLayeredBlend_Implementation();
    
    UFUNCTION(BlueprintCallable)
    UAnimMontage* GetCurrentJumpMontage(EMIASeekerJumpStateType jumpStateType);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FGameplayTag GetCurrentHoldingItemTag() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FMIAHoldingItemProjectileInfo GetCurrentHoldingItemProjectileInfo() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetCurrentHoldingItemId() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    EMIADamageReactType GetCurrentDamageReactType() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UAnimMontage* GetCurrentDamageReactMontage() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetCurrentComboNum() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UAnimMontage* GetCurrentComboMontage(FGameplayTag AttackTag) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetCurrentComboIndex() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    EMIAComboAttackType GetCurrentComboAttackType() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UAnimMontage* GetCurrentChargeAttackMontage(bool inbFullCharged) const;
    
    UFUNCTION(BlueprintCallable)
    void EnableLayer(EMIASeekerLayeredBlendType BlendType, bool bEnable);
    
    UFUNCTION(BlueprintCallable)
    void Dispatch_OnAttacked();
    
    UFUNCTION(BlueprintCallable)
    void DisableLayer(EMIASeekerLayeredBlendType BlendType, bool bDisable);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnPostTakeDamage(float Damage, FVector HitLocation, UPrimitiveComponent* FHitComponent, const UMIADamageTypeBase* DamageType, AActor* DamageCauser, EMIADamageReactType reactType);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnNearDeathStart(FMIACauseOfDeath causeOfDeath);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnNearDeathEnd();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnDied();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnDead();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnBleedStart();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnBleedEnd();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FMIACauseOfDeath BP_GetCauseOfDeath() const;
    
    UFUNCTION(BlueprintCallable)
    void AddGameplayTagWithNotifyToAnimBP(FGameplayTag Tag);
    

    // Fix for true pure virtual functions not being implemented

private:
    EMIADamageReactType DamageReactType = static_cast<EMIADamageReactType>(0);

public:
    // Native combat state belongs to a live seeker. Use a snapshot to supply a later
    // combo stage or an explicit cause of death when replaying a captured encounter.
    void SetPreviewComboStage(int32 Index) { NextComboIndex = FMath::Max(0, Index); }
    void SetPreviewComboHit(int32 Index) { ComboHitIndex = Index; }
    void SetPreviewDeathCause(const FMIACauseOfDeath& Cause) { CurrentDeathCause = Cause; }
    bool HasPreviewComboEntry() const { return ActiveAttack.IsSet(); }

private:
    TOptional<FMIASeekerComboInfo> CurrentCombo;
    TOptional<FMIASeekerMeleeAttackInfo> ActiveAttack;
    FMIACauseOfDeath CurrentDeathCause;
    EMIAComboAttackType ComboAttackType = EMIAComboAttackType::Normal;
    int32 CurrentComboIndex = INDEX_NONE;
    int32 ComboHitIndex = INDEX_NONE;
    int32 NextComboIndex = 0;
    const FMIASeekerMeleeAttackInfo* FindComboRow(const FMIASeekerComboInfo& Combo, int32 Stage, EMIAComboAttackType Attack) const;
    FGameplayTag CurrentLoadoutTag() const;

private:
    TOptional<FMIASeekerJumpIndividualInfo> SelectedJump;
    TArray<FGameplayTag> AimingLoadouts;
    int32 RemainingBloodSplashes = 0;
};

