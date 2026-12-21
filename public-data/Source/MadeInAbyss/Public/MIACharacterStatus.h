#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
// Vector is supplied by CoreMinimal.h
#include "ECharaStatusKind.h"
#include "ECostumePart.h"
#include "EItemKind.h"
#include "ELimitFuncKind.h"
#include "EShortcutKey.h"
#include "ESkillEffectKind.h"
#include "ESkillKind.h"
#include "ESkillSubCategory.h"
#include "EStatusActionItem.h"
#include "ESubtractionMotionKind.h"
#include "EWeaponKind.h"
#include "MIAChangeSubGaugeDelegateDelegate.h"
#include "MIACharacterAttribute.h"
#include "MIACharacterStatusDelegateDelegate.h"
#include "MIAItem.h"
#include "MIAItemRingMenuInfo.h"
#include "MIALifeGaugeDelegateDelegate.h"
#include "MIALvParameter.h"
#include "MIARateOfRisingLoadDelegateDelegate.h"
#include "MIARisingLoadDelegateDelegate.h"
#include "MIASelectItemDelegateDelegate.h"
#include "MIASetSettingIndexDelegateDelegate.h"
#include "MIASignOfRisingLoadDelegateDelegate.h"
#include "MIASkillRankUpDelegateDelegate.h"
#include "MIAStaminaPenaltyDelegateDelegate.h"
#include "MIAStatusMotionDelegateDelegate.h"
#include "MIASubGaugeWork.h"
#include "MIATutorialDelegateDelegate.h"
#include "MIAMotionSubtraction.h"
#include "MIARisingLoadSetting.h"
#include "MIACharacterStatus.generated.h"

class UMIAAbnormalState;
class UMIACharaStatusSetting;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIACharacterStatus : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterStatusDelegate OnEndedInitialzeDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIARisingLoadDelegate OnTriggeredRisingLoadDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASignOfRisingLoadDelegate OnSignOfRisingLoadDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIARateOfRisingLoadDelegate OnRateOfRisingLoadDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterStatusDelegate OnCancelingRisingLoadSign;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAStatusMotionDelegate OnChangedFatigueMotionDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIALifeGaugeDelegate OnChangedMaxLifeGaugeDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIALifeGaugeDelegate OnUpdateLifeGaugeDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAChangeSubGaugeDelegate OnChangedSubGaugeValue;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASelectItemDelegate OnUpdateSelectItemDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASelectItemDelegate OnPreSelectRingPointDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterStatusDelegate OnExplorerLevelUpDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASkillRankUpDelegate OnSkillRankUpDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASetSettingIndexDelegate OnSetSettingIndexDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIATutorialDelegate OnTutorialDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAStaminaPenaltyDelegate OnStaminaPenaltyDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterStatusDelegate OnStarvingDelegate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterAttribute Attribute;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Life;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIALvParameter Parameter;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsCalculate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bInitializeStatus;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Satiety;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Stamina;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float RisingLoadGauge;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float RisingLoadReleaseTimer;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIACharaStatusSetting* StatusInfo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<float> AccSuppRates;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<float> RisingLoadTimers;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIASubGaugeWork> SubGaugeWorks;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAItem> BulletList;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAItem> ArrowList;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAItem> BaitList;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<float> DurableRedRates;
    
public:
    UMIACharacterStatus();

    UFUNCTION(BlueprintCallable)
    bool UseSelectWeapon();
    
    UFUNCTION(BlueprintCallable)
    bool UseSelectOthers();
    
    UFUNCTION(BlueprintCallable)
    bool UseSelectItem();
    
    UFUNCTION(BlueprintCallable)
    bool UseSelectBullet();
    
    UFUNCTION(BlueprintCallable)
    bool UseItemByKind(const EItemKind InKind);
    
    UFUNCTION(BlueprintCallable)
    bool UseItemById(const int32 ItemId, bool bRuck);
    
    UFUNCTION(BlueprintCallable)
    bool UpdateSelectItemInfoWhenAdding(const int32 ItemId);
    
    UFUNCTION(BlueprintCallable)
    bool UpdateSelectItemInfo(const int32 ItemId, const bool bUpdateEquip);
    
    UFUNCTION(BlueprintCallable)
    void UpdateRisingLoadLocation(const FVector InLocation, const float InModifier);
    
    UFUNCTION(BlueprintCallable)
    void UpdateOrthParamater(const FMIACharacterAttribute& InAttribute);
    
    UFUNCTION(BlueprintCallable)
    bool UpdateEquipItemRemove(const int32 Index);
    
    UFUNCTION(BlueprintCallable)
    bool UpdateCarrySlot(const int32 Slot, const int32 OldSlot);
    
    UFUNCTION(BlueprintCallable)
    void UpdateAllSettingItemList();
    
    UFUNCTION(BlueprintCallable)
    void UpdateAcquiredSkill();
    
    UFUNCTION(BlueprintCallable)
    void UpdateAccessoryParamater();
    
    UFUNCTION(BlueprintCallable)
    void SwapRingIndex(const int32 Origin, const int32 Target);
    
    UFUNCTION(BlueprintCallable)
    void StatusTick(const float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    float SetTimeLifeDecrease(const float deltaTime, const bool bUpdateLife);
    
    UFUNCTION(BlueprintCallable)
    void SetSubtractionMotion(const ESubtractionMotionKind Motion, const float Rate, const bool bExport);
    
    UFUNCTION(BlueprintCallable)
    void SetStaminaPenalty(const bool bFlag);
    
    UFUNCTION(BlueprintCallable)
    void SetShortcut(const int32 Index, const int32 SlotIdx);
    
    UFUNCTION(BlueprintCallable)
    void SetSettingIndex(const int32 Index, const EItemKind itemKind);
    
    UFUNCTION(BlueprintCallable)
    void SetRisingLoadOccurTime(const float Value);
    
    UFUNCTION(BlueprintCallable)
    void SetRisingLoadDecreaseRate(const float Rate);
    
    UFUNCTION(BlueprintCallable)
    void SetRecoveryStamina(const bool bFlag);
    
    UFUNCTION(BlueprintCallable)
    void SetOrthParameter();
    
    UFUNCTION(BlueprintCallable)
    void SetLimitFunction(const ELimitFuncKind Kind, const bool bFlag);
    
    UFUNCTION(BlueprintCallable)
    int32 SetEmptyEquipSlot(const int32 ItemId);
    
    UFUNCTION(BlueprintCallable)
    void SetDamage(const float Damage);
    
    UFUNCTION(BlueprintCallable)
    void SelectRingPoint(const int32 Index);
    
    UFUNCTION(BlueprintCallable)
    void ResetRisingLoadTimer();
    
    UFUNCTION(BlueprintCallable)
    void RecoverySubGauge(const ECharaStatusKind InKind, const float Value);
    
    UFUNCTION(BlueprintCallable)
    void RecoveryLife(float deltaLife);
    
    UFUNCTION(BlueprintCallable)
    void RecoveryItem(const FMIAItem& SetItem);
    
    UFUNCTION(BlueprintCallable)
    void OnChangeAbnormalState();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsSetBackpackComponent() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsRisingLoad() const;
    
    UFUNCTION(BlueprintCallable)
    void InitializeRisingLoadLocation(const FVector InLocation);
    
    UFUNCTION(BlueprintCallable)
    void Initialize(const FMIACharacterAttribute& InAttribute, const int32 Floor, UMIAAbnormalState* State);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetWeaponSkillEffectValue(const EWeaponKind WpKind, const ESkillEffectKind Effect) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetSubGaugeValue(const ECharaStatusKind InKind) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetSubGaugeRate(const ECharaStatusKind InKind) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetStatusInfo(const ECharaStatusKind Kind, float& Value, float& Rate);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetStaminaRecoveryRemainingTime(float overrideStamina) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetSkillRank(const ESkillKind Kind, const bool bSupporter) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetSkillNewEffectValue(const ESkillEffectKind Effect, const ESkillSubCategory SubCate) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetSkillEffectValue(const ESkillKind Kind, const ESkillEffectKind Effect) const;
    
    UFUNCTION(BlueprintCallable)
    void GetShortcutInfo(const EShortcutKey Key, int32& SlotIdx, int32& ItemId);
    
    UFUNCTION(BlueprintCallable)
    int32 GetShortcutIndex(const int32 Index);
    
    UFUNCTION(BlueprintCallable)
    int32 GetShortcutId(const EShortcutKey Key);
    
    UFUNCTION(BlueprintCallable)
    int32 GetSettingIndex(const EItemKind itemKind);
    
    UFUNCTION(BlueprintCallable)
    void GetSelectWeapon(FMIAItem& Item, FMIAItem& Setting);
    
    UFUNCTION(BlueprintCallable)
    FMIAItem GetSelectOthers();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FString GetRisingLoadInfoToString() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetRecoveryInfo(const ECharaStatusKind Kind, const float SetVal, const bool bCalc, float& Value, float& Rate);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetOffensivePower(const bool bWeapon, int32& Value, int32& Correction);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetMaxStamina() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetMaxLife() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetLimitFuncBit() const;
    
    UFUNCTION(BlueprintCallable)
    FMIAItemRingMenuInfo GetItemRingMenuInfo();
    
    UFUNCTION(BlueprintCallable)
    int32 GetItemIdByKind(const EItemKind InKind);
    
    UFUNCTION(BlueprintCallable)
    void GetEquipCostumeInfo(const ECostumePart Part, int32& ItemId);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetDefensePower(int32& Value, int32& Correction);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetAttackFactor() const;
    
    UFUNCTION(BlueprintCallable)
    void ForcedRecoveryStatus();
    
    UFUNCTION(BlueprintCallable)
    bool DecSubGauge(const ECharaStatusKind InKind, const float Value);
    
    UFUNCTION(BlueprintCallable)
    bool DecSelectWeaponDurable();
    
    UFUNCTION(BlueprintCallable)
    void DecFastTravel(const float InLife, const float InSatiety);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FString Conv_CharaStatusToString() const;
    
    UFUNCTION(BlueprintCallable)
    bool ChangeSelectItemToFirstValidItem();
    
    UFUNCTION(BlueprintCallable)
    bool ChangeSelectItemByKind(const EItemKind InKind);
    
    UFUNCTION(BlueprintCallable)
    bool ChangeSelectItemById(const int32 ItemId);
    
    UFUNCTION(BlueprintCallable)
    bool ChangeSelectBullet(const bool bAdd);
    
    UFUNCTION(BlueprintCallable)
    bool CanUseShortcut(const EShortcutKey Key);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanUseRingItemByKind(const EItemKind itemKind);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanUseRingItemById(const int32 ItemId);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 CanSelectActionMenu(const EStatusActionItem Item) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanRecoveryItem(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    bool AddExplorerExp(const int32 Value, const bool bEvent);
    
    UFUNCTION(BlueprintCallable)
    void ActivateShortcut(const EShortcutKey Key);

private:
    float MaxLifeBonus = 0.f;

private:
    FVector RisingLoadLocation = FVector::ZeroVector;

public:
    // Authoring input for inventory normally supplied by the retail status manager.
    void SetInventoryContext(const FMIACharacterAttribute& SourceAttribute, UObject* Bag, const FMIAItemRingMenuInfo& Ring);

private:
    TWeakObjectPtr<UObject> InventoryBag;
    int32 SelectedWeapon = INDEX_NONE;
    int32 SelectedOther = INDEX_NONE;
    int32 SettingIndices[3] = { INDEX_NONE, INDEX_NONE, INDEX_NONE };

private:
    int32 FirstRingIndex = 0;
    FMIAItem SlotItem(int32 Index) const;

public:
    void SetPreviewRecoveryContext(class UMIAAbnormalState* State, float ReleaseDelay);
    void UpdatePreviewSubGauge(ECharaStatusKind Kind, float NewValue);

private:
    TWeakObjectPtr<class UMIAAbnormalState> RecoveryState;
    float ReleaseInterval = 10.f;
    float LoadMultiplier = 1.f;
    float PreviousLoad = -1.f;
    float SatietyThreshold = 100.f;
    float StarvingDelay = 0.f;

private:
    float OffensiveAccessoryBonus() const;

private:
    uint32 LimitFunctionMask = 0;
    int32 PriorAbnormalMask = 0;
    bool bRecoveryEnabled = false;
    bool bStaminaPenaltyActive = false;
    bool bAcceptExplorerExp = true;
    float RecoverySatiety = -1.f;
    float RecoveryPerSecond = 20.f;
    float AbnormalSatietyFactor = 1.f;
    float SkillSatietyFactor = 1.f;
    float LoadDuration = 10.f;
    float LoadLifeCost = 0.f;
    float LoadCost(ECharaStatusKind Kind, float DeltaSeconds) const;
    const UMIACharaStatusSetting* GetStatusRules() const;
    void RefreshRecoverySpeed();

public:
    int32 GetPreviewLimitMask() const { return static_cast<int32>(LimitFunctionMask); }

private:
    bool CanCalculateStatus() const;
    void PlayHungerSound() const;
    void UpdateLoadSign(bool bAscending);
    void UpdateLoadRate();
    float MotionWeight() const;
    float MotionRate = 0.f;
    int32 MotionWeightIndex = 0;
    float MeasuredBagWeight = 0.f;
    bool bShowFatigueMotion = false;
    ESubtractionMotionKind LastMotion = ESubtractionMotionKind(255);
    bool bLoadRulesReady = false;
    int32 LoadFloor = 1;
    int32 LoadSign = 0;
    float LoadDecayDelay = 1.f;
    float AscentRemainder = 0.f;

private:
    FMIAMotionSubtraction MotionRule;
    FMIARisingLoadSetting LoadRule;

public:
    void SetPreviewSubGauge(ECharaStatusKind Kind, float NewValue);
    void SetPreviewExplorerLevel(int32 Value);
    void SetPreviewLoadFloor(int32 Floor);

private:
    int32 RingId(int32 Index) const;
    int32 InventoryCount(int32 Id) const;
    bool KindMatches(int32 Id, EItemKind Kind) const;
    int32 AmmoGroup() const;
    TArray<FMIAItem>& AmmoList(int32 Group);
    void RefreshAmmo(int32 Group);
    bool SpendOne(int32 Id);
    bool UseRingSlot(int32& Selected, bool bGeneral);
    void AnnounceRingUse();

public:
    void ResetPreviewSelection();
};

