#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
// Vector is supplied by CoreMinimal.h
#include "GameplayTagContainer.h"
#include "ESkillEffectKind.h"
#include "ESkillKind.h"
#include "ESkillSubCategory.h"
#include "EStatusActionItem.h"
#include "MIAItem.h"
#include "MIAPlayerInterface.generated.h"

class AMIAGimmickBase;
class UForceFeedbackEffect;
class UMIAClimbWallComponent;
class UMIAGimmickInteractionComponent;
class UObject;
class UStaticMesh;

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAPlayerInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAPlayerInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void TakeBackpack(int32 BackpackItemId);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void StopForceFeedback(UForceFeedbackEffect* FFBE, FName TagName);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SetLastStandingLocation(FVector Location);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void ResetLocationInfo(FVector Location);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void RemoveSkill(int32 skillId);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void ReleaseSkill(int32 skillId);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void PutBackpack();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void PlayVibration(const FGameplayTag& Tag);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void PlayForceFeedback(UForceFeedbackEffect* FFBE, bool bLooping, FName TagName);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnTakeBackpack(int32 BackpackItemId, bool initialVisibility);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnSequenceStart();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnSequenceEnd();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnPutBackpack();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnOpenedSysMenu();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnOpenedPauseMenu();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnDrawnWater();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnClosedSysMenu();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnClosedPauseMenu();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnClosedOptionMenu();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnClosedEquipMenu();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void LightOn();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void LightOff();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void ItemSwitchOn();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void ItemSwitchOff();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsReleaseSkill(int32 skillId) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsOverWeight() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsLightOn() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsItemSwitchOn() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsHoldingItem(FGameplayTag ItemTag) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsEquippingBackpack() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsEnableNotifyStateTick(UObject* ans, const FGameplayTag& Tag) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsEnableNotifyState(UObject* ans, const FGameplayTag& Tag) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    int32 GetSkillRank(const ESkillKind Kind) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    float GetSkillNewEffectValue(const ESkillEffectKind Effect, const ESkillSubCategory SubCate) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    float GetSkillEffectValue(const ESkillKind Kind, const ESkillEffectKind Effect) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    UStaticMesh* GetSetupTentStaticMesh() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    int32 GetSetupTentItemId() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FMIAItem GetSelectOthers() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    int32 GetSelectItemId() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void GetSelectItem(FMIAItem& outItem, FMIAItem& outSetting) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    int32 GetItemIdByTag(const FGameplayTag& Tag) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    UMIAGimmickInteractionComponent* GetGimmickInteractionComponent() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    AMIAGimmickBase* GetCurrentInteractingGimmick() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    UMIAClimbWallComponent* GetClimbWallComponent() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    int32 GetBackpackItemId() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void ForceOverWeight(bool bEnable);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool ConsumeCurrentItem(bool bConsumeOnly);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    int32 CanSelectStatusMenu(const EStatusActionItem Item) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    float CalcFallDamage(FVector Location) const;
    
};

