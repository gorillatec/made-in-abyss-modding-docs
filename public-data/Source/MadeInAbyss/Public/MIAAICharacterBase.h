#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
// Vector2D is supplied by CoreMinimal.h
#include "GameplayTagContainer.h"
#include "AIComboInfo.h"
#include "EButtonIconId.h"
#include "EMIAAIChargeCheckEnum.h"
#include "EMIABoolEnum.h"
#include "EMIACautionEnum.h"
#include "EMIAErrorCodeEnum.h"
#include "ENavMeshAgentEnum.h"
#include "MIACharacterBase.h"
#include "MIACharacterVoidDelegateDelegate.h"
#include "MIAHoldingItemInterface.h"
#include "MIARangedAttackInterface.h"
#include "MIASeekerInterface.h"
#include "Templates/SubclassOf.h"
#include "EWeaponKind.h"
#include "MIASupporterComboSet.h"
#include "MIASupporterComboInfo.h"
#include "MIAAICharacterBase.generated.h"

class AActor;
class AMIAAIControllerBase;
class AMIAHoldingItemBase;
class UAnimMontage;
class UAnimSequence;
class UBehaviorTree;
class UBlackboardData;
class UBlendSpaceBase;
class UMIAAIHumanBareHandsSet;
class UMIAAIHumanWeaponSet;
class UMIAAbnormalState;
class UMIAAnimAIBase;
class UMIAHoldingItemManagerComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAAICharacterBase : public AMIACharacterBase, public IMIARangedAttackInterface, public IMIAHoldingItemInterface, public IMIASeekerInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterVoidDelegate OnSetActionAimFireDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterVoidDelegate OnAnimEnededNotifyDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterVoidDelegate OnMontageCancelNotifyDelegate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBehaviorTree* BTAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlackboardData* BBAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpaceBase* IdleWalkRunAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpaceBase* IdleDashAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UAnimMontage*> DamageAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimSequence* NumbnessAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimSequence* BindAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* BindDamageAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimSequence* TrapAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* TrapDamageAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer AddtionTags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ENavMeshAgentEnum NavAgentSize;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DefaultWalkSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DefaultDashSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float EvadeDistanceScale;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float FlySpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float WalkInterp;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DashInterp;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AttentionPoint;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float WalkAimInterp;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bOverwriteAxisValue;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector2D AxisValue;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bCanKnockback;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bCanBack;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
    bool bSpawnSequence;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bSetTargetActor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bStopAIDuringDamage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 DamagePlayAllMin;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 DamagePlayAllMax;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bPhyColsDisableDeath;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Airtime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsEnemy;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAAbnormalState* AbnormalState;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    uint8 OldAbnormalState;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bUseGroundingDirection;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DamageThresholdSmall;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DamageThresholdMedium;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 DamageAnimIndex;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UAnimSequence*> EventPresetAnim;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float StandingOffsetY;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAAnimAIBase* RefAnimAI;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DrawDistanceAlpha;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAAIControllerBase* AIController;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAAIHumanBareHandsSet* HumanBareHandsSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAAIHumanWeaponSet* HumanWeaponSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 WeaponID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 BulletID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bWeaponEquipped;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAHoldingItemManagerComponent* HoldingItemManagerComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAHoldingItemBase* RefWeapon;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UClass* WeaponBP;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UClass* BulletBP;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float BulletInitialSpeed;
    
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FAIComboInfo ComboInfo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AttackTimeMin;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AttackTimeMax;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float HoldRate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float EvadeRate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 BurstCount;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float SparseRadius;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IsPriorityToWeakPoint;
    
    AMIAAICharacterBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    UAnimMontage* WeaponEquip(bool bEquip, bool bWithMotion);
    
    UFUNCTION(BlueprintCallable)
    void StopAI();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ShowCaution(const EMIACautionEnum Type, const bool bShowButton, const EButtonIconId IconId);
    
    UFUNCTION(BlueprintCallable)
    void SetSpawnSequence(bool bFlag);
    
    UFUNCTION(BlueprintCallable)
    void SetMoveSpeed(const float Speed);
    
    UFUNCTION(BlueprintCallable)
    void SetGhostLocation();
    
    UFUNCTION(BlueprintCallable)
    void SetAlpha(const float Alpha);
    
    UFUNCTION(BlueprintCallable)
    virtual void RestartAI();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void PlayAnim(const int32 AnimNo, const float BlendTime, const bool bLoop);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyRedPoison(bool bStart);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyNumbness(bool bStart);
    
protected:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyMovingTick(float deltaTime);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyMovingEnd();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyMovingBegin(float TotalDuration);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyMontageNockEnd();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyMontageNockBegin();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyMontageCancel();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyJumpingTick(float deltaTime);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyJumpingEnd();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyJumpingBegin(float TotalDuration);
    
public:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyBluePoison(bool bStart);
    
protected:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyAimingTick(float deltaTime);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyAimingEnd();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyAimingBegin(float TotalDuration);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyAimFireBegin();
    
public:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnFallingStart();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnFallingEnd();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnDeaded();
    
    UFUNCTION(BlueprintCallable)
    void OnAbnormalStateChangeState();
    
    UFUNCTION(BlueprintCallable)
    void MoveStopAndReset();
    
    UFUNCTION(BlueprintCallable)
    void IsAlive(EMIABoolEnum& OutPin);
    
    UFUNCTION(BlueprintCallable)
    void InstantDeath();
    
    UFUNCTION(BlueprintCallable)
    UAnimMontage* GetStandupMontage();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetOptimalShootingDistance();
    
    UFUNCTION(BlueprintCallable)
    float GetMovingLendth();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UAnimMontage* GetLandMontage();
    
    UFUNCTION(BlueprintCallable)
    UAnimMontage* GetKnockDownMontage();
    
    UFUNCTION(BlueprintCallable)
    bool GetGroundingDirection(FRotator& Direction);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector GetForwardLocation(float Distance);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UAnimMontage* GetFallMontage();
    
    UFUNCTION(BlueprintCallable)
    void GetEvadeMontage(EMIAErrorCodeEnum& OutPin, const FVector EvadeDir, UAnimMontage*& OutMontage);
    
    UFUNCTION(BlueprintCallable)
    virtual void GetDamageMontageAndSection(EMIAErrorCodeEnum& OutPin, UAnimMontage*& OutMontage, FName& OutSection);
    
    UFUNCTION(BlueprintCallable)
    UAnimMontage* GetComboMontage();
    
    UFUNCTION(BlueprintCallable)
    void ForceShow();
    
    UFUNCTION(BlueprintCallable)
    void FindTargetInCone(const TSubclassOf<AActor> ActorClass, const FGameplayTagContainer TagContainer, float DistanceMin, float DistanceMax, float HalfAngle, const FName& KeyName);
    
    UFUNCTION(BlueprintCallable)
    FVector FindCircledLocation(EMIAErrorCodeEnum& OutPin, const FVector Center, const float RadiusMin, const float RadiusMax);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void EventRestartAI();
    
    UFUNCTION(BlueprintCallable)
    void CopyAppearance(AActor* Src);
    
    UFUNCTION(BlueprintCallable)
    float ComboStart(const int32 InComboNo, AActor* Target);
    
    UFUNCTION(BlueprintCallable)
    void ComboNext(EMIAErrorCodeEnum& OutPin);
    
    UFUNCTION(BlueprintCallable)
    void ComboForwardMove(float deltaTime, const AMIACharacterBase* Target, EMIAAIChargeCheckEnum& OutPin);
    
    UFUNCTION(BlueprintCallable)
    void ComboEnd();
    
    UFUNCTION(BlueprintCallable)
    int32 CheckNavMeshMove(const FVector InStart, const FVector InGoal, FVector& OutGoalPoint, const float AcceptableRadius);
    
    UFUNCTION(BlueprintCallable)
    void CheckForwardChargeToTarget(AMIACharacterBase* Target, EMIAAIChargeCheckEnum& OutPin);
    
    UFUNCTION(BlueprintCallable)
    void ChangeMoveSpeed(bool bDash);
    

public:
    virtual float GetHealth() const override;
    virtual float GetMaxHealth() const override;
    virtual void SetHealth(float NewHealth) override;
    virtual bool GetIsDead() const override;
    virtual void SetHide(bool bHide) override;

protected:
    float CurrentHealth = 1000.f;
    float MaximumHealth = 1000.f;
    int32 DamageSectionIndex = 0;
    bool bBlockAIRestart = false;
    int32 WeaponState = 0;
    float CharacterAlpha = 1.f;

public:
    EWeaponKind GetEquippedWeaponKind() const;

private:
    float WalkSpeedValue = 300.f;
    float DashSpeedValue = 600.f;
    float MovementAcceleration = 2048.f;
    float CurrentMoveSpeed = 300.f;
    float MovementInterp = 0.f;

private:
    FMIASupporterComboSet ActiveCombo;
    FMIASupporterComboInfo MotionRow() const;
    FVector GhostOrigin = FVector::ZeroVector;
    FVector GhostPlayer = FVector::ZeroVector;

public:
    void SetShootingDistances(float Min, float Preferred, float Max) { RangeLimits = FVector(Min, Preferred, Max); }

private:
    FVector RangeLimits = FVector(350.f);

private:
    friend class UMIASpawnManager;
};

