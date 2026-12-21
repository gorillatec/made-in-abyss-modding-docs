#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
#include "UObject/SoftObjectPath.h"
// Vector is supplied by CoreMinimal.h
// Vector2D is supplied by CoreMinimal.h
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "EAbnormalState.h"
#include "EGimmickInput.h"
#include "EItemKind.h"
#include "EMIAFlowEnum.h"
#include "EMIAPlayerClimbType.h"
#include "EMIAPlayerRopeMontageType.h"
#include "EMIAPlayerSpawnType.h"
#include "ESettingMotionKind.h"
#include "EShortcutKey.h"
#include "ESkillKind.h"
#include "MIAApplyCurveInterface.h"
#include "MIAHoldingItemButtonActionInfo.h"
#include "MIAHoldingItemInfo.h"
#include "MIAHoldingItemPutInfo.h"
#include "MIAItem.h"
#include "MIALaunchParam.h"
#include "MIAListItem.h"
#include "MIAMontageCancelInterface.h"
#include "MIAMoveNotifyInterface.h"
#include "MIAPadInterface.h"
#include "MIAPlayerDetrimentalEffectDelegateDelegate.h"
#include "MIAPlayerInterface.h"
#include "MIAPlayerSkillStateChangedDelegateDelegate.h"
#include "MIAPlayerVoidDelegateDelegate.h"
#include "MIARangedAttackInterface.h"
#include "MIASeekerBase.h"
#include "MIATriggerVolumeInterface.h"
#include "Templates/SubclassOf.h"
#include "MIAPlayerBase.generated.h"

class AActor;
class AMIAAISupporterBase;
class AMIACharacterBase;
class AMIAFishingArea;
class AMIAGimmickBase;
class AMIARopeBase;
class AMIARopeSwingHelper;
class UAnimMontage;
class UAnimSequence;
class UBlendSpaceBase;
class UGameplayAbility;
class UMIAANS_MontageCancel;
class UMIAAbnormalState;
class UMIAAdjustMoveToComponent;
class UMIABackPackComponent;
class UMIABattleCutInCameraManager;
class UMIABattleCutInCameraParamSet;
class UMIACharaCollisionComponent;
class UMIACharacterStatus;
class UMIACliffStaggerBackComponent;
class UMIAClimbWallComponent;
class UMIAGimmickInteractionComponent;
class UMIAPartsMeshSourceDataSet;
class UMIAPlayerAbyssCursingDurationTimeInfoSet;
class UMIAPlayerAbyssCursingMontageInfoSet;
class UMIAPlayerCliffStaggerBackInfoSet;
class UMIAPlayerClimbInfoSet;
class UMIAPlayerDetrimentalEffectInfoSet;
class UMIAPlayerMiscMontageInfoSet;
class UMIAPlayerRangedWeaponAbilityInfoSet;
class UMIAPlayerRopeInfoSet;
class UMIAPlayerStaminaParamSet;
class UMIAPlayerStumbleInfoSet;
class UMIAPlayerVibrationInfoSet;
class UMIAProjectileTrajectoryComponent;
class UObject;
class UPrimitiveComponent;
class USkeletalMesh;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAPlayerBase : public AMIASeekerBase, public IMIAPadInterface, public IMIAMontageCancelInterface, public IMIARangedAttackInterface, public IMIAPlayerInterface, public IMIAApplyCurveInterface, public IMIAMoveNotifyInterface, public IMIATriggerVolumeInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAClimbWallComponent* ClimbWallComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIACliffStaggerBackComponent* CliffStaggerBackComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAProjectileTrajectoryComponent* ProjectileTrajectoryComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIABackPackComponent* BackpackComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIABattleCutInCameraManager* BattleCutInCameraManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIACharaCollisionComponent* CharaCollisionComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAAdjustMoveToComponent* AdjustMoveToComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bPlayableCharacter;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector2D InputMoveAxis;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector2D RawInputMoveAxis;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector2D InputTurnAxis;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector2D InputMouseAxis;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float BaseLookUpRate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float BaseTurnRate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float RightLeverPower;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bLeftLeverUpDown;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bLeftLeverAxisByActorRotation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IsL2R3ButtonOn;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IsR3ButtonToggle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CrouchingCapsuleHalfHeight;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float FallDamageScale;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float FallDamageMinDist;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float RisingLoadDecreaseRate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<USkeletalMesh*> HardLinkMeshes;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSoftObjectPath RegSettingInfoSetPath;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPlayerClimbInfoSet* ClimbInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPlayerRopeInfoSet* RopeInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPlayerCliffStaggerBackInfoSet* CliffStaggerBackInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPlayerStumbleInfoSet* StumbleInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPlayerAbyssCursingMontageInfoSet* AbyssCursingMontageInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPlayerMiscMontageInfoSet* MiscMontageInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPlayerDetrimentalEffectInfoSet* DetrimentalEffectInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPlayerAbyssCursingDurationTimeInfoSet* AbyssCursingDurationTimeInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPlayerVibrationInfoSet* VibrationInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAAbnormalState* DetrimentalEffectManager;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerDetrimentalEffectDelegate OnDetrimentalEffectAddDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerDetrimentalEffectDelegate OnDetrimentalEffectRemoveDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerVoidDelegate OnOpenedRingMenuDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerVoidDelegate OnClosedRingMenuDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerVoidDelegate OnClosedOptionMenuDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerVoidDelegate OnAbyssCursedDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerVoidDelegate OnStaminaPenaltyBeginDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerVoidDelegate OnStaminaPenaltyEndDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerVoidDelegate OnApplyLoadData;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerVoidDelegate OnWeaponBrokenDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerSkillStateChangedDelegate OnSkillStateChangedDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerVoidDelegate OnClosedDebugMenuDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerVoidDelegate OnCompletedGeneratePartsMeshDelegate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIACharacterStatus* StatusManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPartsMeshSourceDataSet* GenericPartsMeshSourceDataSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPartsMeshSourceDataSet* NamedPartsMeshSourceDataSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPlayerRangedWeaponAbilityInfoSet* RangedWeaponAbilityInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPlayerStaminaParamSet* StaminaParamSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag CurrentL2R3AbilitiesTag;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIALaunchParam LaunchParam;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector GenericPurposLocation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FRotator GenericPurposRotation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector GenericPurposVector;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<int32> GenericPurposIntegers;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<AActor> RopeActorClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIARopeSwingHelper* RopeSwingHelper;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIABattleCutInCameraParamSet* BattleCutInCameraParamSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float BoringTimerRateMin;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float BoringTimerRateMax;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ButtonPressTwiceInterval;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ButtonLongPressTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CameraXAxisSensitivityScaleMin;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CameraXAxisSensitivityScaleMax;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CameraYAxisSensitivityScaleMin;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CameraYAxisSensitivityScaleMax;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MouseSensitivityScaleMin;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MouseSensitivityScaleMax;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 BackpackItemId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIAPlayerSpawnType SpawnType;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 CannotAddItemReason;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bMontageCancelByJump;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bMontageCancelByAttack;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bMontageCancelByLever;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bMontageCancelByCombo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MontageCancelBlendOutTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector LastStandingLocation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IsOffLedge;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UGameplayAbility> EquipHoldingItemGAClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UGameplayAbility> FishingGAClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UGameplayAbility> EvadeGAClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UGameplayAbility> JumpLoopGAClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UGameplayAbility> ClimbWallGAClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UGameplayAbility> ClimbWallMantleDownGAClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UGameplayAbility> ClimbWallAttackGAClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UGameplayAbility> RopeAttackGAClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UGameplayAbility> ComboAttackGAClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UGameplayAbility> SlidingGAClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UGameplayAbility> LightGAClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UGameplayAbility> LockOnGAClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UGameplayAbility> BoringGAClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UGameplayAbility> AbyssCurseGAClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<UAnimMontage> MontageCancelMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<AMIAGimmickBase> RopeInteractingGimmick;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<AMIAFishingArea> RefFishingAreaActor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<AMIACharacterBase> RefSupporterReg;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAGimmickInteractionComponent* GimmickInteraction;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIARopeBase* RopeActor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<UMIAANS_MontageCancel> CurrentMontageCancel;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<UObject*> ActiveCrawlAreas;
    
public:
    AMIAPlayerBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void UpdateAbyssCurseDuration();
    
    UFUNCTION(BlueprintCallable)
    void StopGimmickInteraction();
    
    UFUNCTION(BlueprintCallable)
    void StartPlay();
    
    UFUNCTION(BlueprintCallable)
    void SetupRope(int32 ropeId);
    
    UFUNCTION(BlueprintCallable)
    void SetRopeInteractingGimmick(AMIAGimmickBase* Gimmick);
    
    UFUNCTION(BlueprintCallable)
    void SetGenericPurposeInteger(int32 idx, int32 Val);
    
    UFUNCTION(BlueprintCallable)
    void ResetTPSCamrera();
    
    UFUNCTION(BlueprintCallable)
    void RemoveRope(bool bImmediate);
    
    UFUNCTION(BlueprintCallable)
    void ReleaseRope(bool bWantAutoRetrieveRope);
    
    UFUNCTION(BlueprintCallable)
    void RecoveryByItemId(int32 ItemId);
    
    UFUNCTION(BlueprintCallable)
    void RecoveryByCurrentHoldingItem();
    
    UFUNCTION(BlueprintCallable)
    void OnWetPants(bool bStart);
    
    UFUNCTION(BlueprintCallable)
    void OnUpdateLifeGauge(float Life);
    
    UFUNCTION(BlueprintCallable)
    void OnTriggeredRisingLoad(bool bFlag);
    
    UFUNCTION(BlueprintCallable)
    void OnStarving();
    
    UFUNCTION(BlueprintCallable)
    void OnStartTutorial(int32 tutorialId);
    
    UFUNCTION(BlueprintCallable)
    void OnSignOfRisingLoad(int32 Step);
    
protected:
    UFUNCTION(BlueprintCallable)
    void OnSetSettingIndex(int32 prevId, int32 newId, EItemKind itemKind);
    
public:
    UFUNCTION(BlueprintCallable)
    void OnRopeClimbStart();
    
    UFUNCTION(BlueprintCallable)
    void OnRopeClimbEnd();
    
    UFUNCTION(BlueprintCallable)
    void OnRemovedSkill(int32 skillId);
    
    UFUNCTION(BlueprintCallable)
    void OnReleasedSkill(int32 skillId);
    
    UFUNCTION(BlueprintCallable)
    void OnLevelLoaded();
    
    UFUNCTION(BlueprintCallable)
    void OnEnterCliffEdge(bool bJumpOff);
    
    UFUNCTION(BlueprintCallable)
    void OnEndTutorial();
    
    UFUNCTION(BlueprintCallable)
    void OnDetrimentalEffectChangeState();
    
    UFUNCTION(BlueprintCallable)
    void OnDetachedHoldingItem(const FMIAHoldingItemInfo& prevItemInfo);
    
protected:
    UFUNCTION(BlueprintCallable)
    void OnDeleteParty(AMIACharacterBase* chara);
    
    UFUNCTION(BlueprintCallable)
    void OnDeepWaterSurfaceOut();
    
    UFUNCTION(BlueprintCallable)
    void OnDeepWaterSurfaceIn(FVector surfaceLoc);
    
private:
    UFUNCTION(BlueprintCallable)
    void OnCompletedGeneratePartsMesh();
    
public:
    UFUNCTION(BlueprintCallable)
    void OnClosedDebugMenu();
    
    UFUNCTION(BlueprintCallable)
    void OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo);
    
    UFUNCTION(BlueprintCallable)
    void OnAilmentChangeState(ESettingMotionKind Motion);
    
protected:
    UFUNCTION(BlueprintCallable)
    void OnAddParty(AMIACharacterBase* chara);
    
public:
    UFUNCTION(BlueprintCallable)
    void MontageCancel_MontageStop(bool bCancel);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsWearingRoomwear() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsSetupRope(AActor* CheckGimmick) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsRopeInteractingGimmickRopeVine() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsRopeInteractingGimmick(AActor* CheckGimmick) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsInSafeHouse() const;
    
    UFUNCTION(BlueprintCallable)
    void InterpCapsuleRadius(float newRadius, float Duration);
    
    UFUNCTION(BlueprintCallable)
    void HydrationByCurrentHoldingItem();
    
    UFUNCTION(BlueprintCallable)
    bool HasRope();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool HasItemKind(EItemKind itemKind, bool bCheckRingSlot, bool bCheckBackpack);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool HasItemId(int32 ItemId, bool bCheckRingSlot, bool bCheckBackpack, bool bCheckImportant);
    
    UFUNCTION(BlueprintCallable)
    bool HasItem(const FGameplayTag& ItemTag, bool bCheckRingSlot, bool bCheckBackpack);
    
    UFUNCTION(BlueprintCallable)
    bool HasAllItems(const FGameplayTagContainer& itemTags, bool bCheckRingSlot, bool bCheckBackpack);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    AMIAAISupporterBase* GetSupporterReg() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UAnimMontage* GetRopeMontage(const EMIAPlayerRopeMontageType& Type) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    AMIAGimmickBase* GetRopeInteractingGimmick() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    AMIARopeBase* GetRopeActor() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UAnimMontage* GetMiscMontage(const FGameplayTag& keyTag) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector GetLastInputMoveVector() const;
    
    UFUNCTION(BlueprintCallable)
    TArray<FMIAListItem> GetItemListOfKind(const EItemKind InKind);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetHasItemIdNum(int32 ItemId);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetGenericPurposeInteger(int32 idx) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UAnimMontage* GetCurrentStumbleMontage() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FMIAHoldingItemPutInfo GetCurrentHoldingItemPutInfo() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FMIAHoldingItemButtonActionInfo GetCurrentHoldingItemButtonActionInfo() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UAnimSequence* GetClimbUsingItemIdleAnim(const FGameplayTag& ItemTag, const EMIAPlayerClimbType& Type) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UBlendSpaceBase* GetClimbMoveBlendSpace(const FGameplayTag& ItemTag, const EMIAPlayerClimbType& Type) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UAnimMontage* GetCliffStaggerBackMontage() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UMIABackPackComponent* GetBackPackComponent();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool ExpandHasItemKind(EItemKind itemKind, int32 InWork, bool bCheckRingSlot, bool bCheckBackpack);
    
    UFUNCTION(BlueprintCallable)
    void DecItemById(int32 ItemId, int32 Num);
    
    UFUNCTION(BlueprintCallable)
    void DebugSufferAbyssCurse();
    
    UFUNCTION(BlueprintCallable)
    void DebugIncontinence();
    
    UFUNCTION(BlueprintCallable, Exec)
    void DebugChangeHoldingItem(int32 ItemId);
    
    UFUNCTION(BlueprintCallable)
    bool ConsumeItem(int32 ItemId);
    
    UFUNCTION(BlueprintCallable)
    bool CheckStartGimmickInteractAbility(EGimmickInput gimmickInput);
    
    UFUNCTION(BlueprintCallable)
    bool CheckRopeSetForRopeClimb();
    
    UFUNCTION(BlueprintCallable)
    bool CheckRopeRemove();
    
    UFUNCTION(BlueprintCallable)
    bool CheckRopeClimb();
    
    UFUNCTION(BlueprintCallable)
    bool CheckHakenSet();
    
    UFUNCTION(BlueprintCallable)
    bool CheckFishing();
    
    UFUNCTION(BlueprintCallable)
    void ChangeClothes(bool bRoomwear);
    
    UFUNCTION(BlueprintCallable)
    void CatchRope();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanUseRangedWeapon() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanStatusActionMenuShortcut() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanShowWallClimbingIcon() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanEvade() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanAutoRetrieveRope() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanAddItems(const TArray<FMIAItem>& List);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanAddItem(const int32 ID, const int32 Num);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanAddEvenOneItem(const TArray<FMIAItem>& List);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_SpawnWeaponBrokenEffect();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_ShowActionHelp();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnUpdateLifeGauge(float Life);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnStaminaPenaltyWarning();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnRecoveryHealth();
    
    UFUNCTION(BlueprintCallable)
    void BP_OnPressedShortcutKey(EMIAFlowEnum& OutPin, const EShortcutKey Key, bool bRightButton);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnPlayerStartOnWall();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnHydration();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnDetrimentalEffectRemove(const EAbnormalState State);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnDetrimentalEffectAdd(const EAbnormalState State);
    
    UFUNCTION(BlueprintCallable)
    void BP_OnChangedSkillLevel(ESkillKind Kind);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_HideActionHelp();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    UPrimitiveComponent* BP_GetActionHelp();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool BP_CheckInputTalkEvent();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_CancelL2R3();
    
    UFUNCTION(BlueprintCallable)
    void ASSequenceStart();
    
    UFUNCTION(BlueprintCallable)
    void ASSequenceEnd();
    
    UFUNCTION(BlueprintCallable)
    void ASResetLocationInfo(const FVector Location);
    
    UFUNCTION(BlueprintCallable)
    bool ASIsBusy(const bool bIsEvent, const bool bIsTutorial);
    
    UFUNCTION(BlueprintCallable)
    void AddItems(const TArray<FMIAItem>& List);
    
    UFUNCTION(BlueprintCallable)
    void AddItem(const int32 ID, const int32 Num);
    
    UFUNCTION(BlueprintCallable)
    void AddGenericPurposeInteger(int32 idx, int32 Val);
    

    // Fix for true pure virtual functions not being implemented

public:
    virtual float GetHealth() const override;
    virtual float GetMaxHealth() const override;
    virtual bool GetIsDead() const override;

public:
    void EnterPreviewCrawlArea(UObject* Area);
    void LeavePreviewCrawlArea(UObject* Area);
    bool InPreviewCrawlArea() const { return ActiveCrawlAreas.Num() > 0; }
    void SetPreviewCrawlBlocked(bool Blocked) { bCrawlBlocked = Blocked; }

private:
    bool bCrawlBlocked = false;
    bool bCrawlRequested = false;
    FVector LastResetLocation = FVector::ZeroVector;

public:
    UMIAGimmickInteractionComponent* GetGimmickInteractionComponent() const { return GimmickInteraction; }
    void SetPreviewRopeGimmick(AMIAGimmickBase* Gimmick);
    AMIAGimmickBase* GetPreviewRopeGimmick() const;

private:
    static FGameplayTag PlayerTag(const TCHAR* NameToFind);
    static int32 RopeActorIndex(AMIAGimmickBase* Gimmick);
    bool IsRegPlayerMode() const;

private:
    bool bPreviewTutorialActive = false;
    int32 PreviewTutorialId = 0;
    bool bPreviewAbyssWarning = false;
    float PreviewStarvationStamina = 0.f;
    FVector DeepWaterCameraOffset = FVector::ZeroVector;
    FTimerHandle CapsuleRadiusTimer;
    float RadiusFrom = 0.f;
    float RadiusTo = 0.f;
    float RadiusElapsed = 0.f;
    float RadiusDuration = 0.f;
    void AdvanceCapsuleRadius();
    void RefreshAfterPause();
    int32 ResolveBackpackForSkills() const;
};

