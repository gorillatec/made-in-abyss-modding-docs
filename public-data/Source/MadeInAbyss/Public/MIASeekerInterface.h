#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
// Vector is supplied by CoreMinimal.h
// Vector2D is supplied by CoreMinimal.h
#include "GameplayTagContainer.h"
#include "EGender.h"
#include "MIACharacterAttribute.h"
#include "MIAHitStopParam.h"
#include "MIASeekerAttackParam.h"
#include "MIASeekerLoadedLayeredBlend.h"
#include "MIASeekerInterface.generated.h"

class AMIAGimmickBase;
class UBlendSpace1D;

UINTERFACE(Blueprintable, MinimalAPI)
class UMIASeekerInterface : public UInterface {
    GENERATED_BODY()
};

class IMIASeekerInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void ToStandOnGround(float checkFloorDist);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnGot(AMIAGimmickBase* gotGimmick);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    float GetWeightRate() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    float GetWalkBlendSpaceWeightRate() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void GetMoveVectorScale(float& outForLockOn, float& outForRopingLR, float& outForOther) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FMIASeekerAttackParam GetMeleeAttackParamFromTag(const FGameplayTag& AttackTag) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FMIASeekerLoadedLayeredBlend GetLoadedLayeredBlend(const FGameplayTag& ItemTag);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FVector GetInputMoveVector() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FVector2D GetInputMoveAxis() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    EGender GetGender() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FMIASeekerAttackParam GetCurrentMeleeAttackParam() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    float GetCurrentMaxWeight(bool bModifiedValue) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FMIASeekerLoadedLayeredBlend GetCurrentLoadedLayeredBlend();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    UBlendSpace1D* GetCurrentIdleBlendSpace();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FMIAHitStopParam GetCurrentHitStopParam() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    int32 GetCurrentAttackId() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FMIACharacterAttribute GetCharacterAttribute() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    float GetAnimPlayRate() const;
    
};

