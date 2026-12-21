#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "MIAHoldingItemInfo.h"
#include "MIAHoldingItemInterface.generated.h"

class AMIAHoldingItemBase;
class UAnimMontage;
class UMIAHoldingItemManagerComponent;

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAHoldingItemInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAHoldingItemInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void StoreHoldingItemId();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void RestoreHoldingItemTemporary(float Delay, bool bUpdateRingMenuSelectingItemState);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void RestoreHoldingItemId(int32& outItemId, bool& outIsEmptyHand, bool bDontPop);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    UMIAHoldingItemManagerComponent* GetHoldingItemManagerComponent() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FMIAHoldingItemInfo GetHoldingItemInfo(int32 ItemId) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    UAnimMontage* GetHoldingItemEquipMontage(int32 ItemId, bool bWantEquip) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FMIAHoldingItemInfo GetCurrentHoldingItemInfo() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    AMIAHoldingItemBase* GetCurrentHoldingItem() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void ChangeHoldingItemTemporary(int32 ItemId, bool bUpdateRingMenuSelectingItemState);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void ChangeHoldingItem(int32 ItemId, bool bWithMotion);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void ChangeHeadLightItem(int32 HatItemId);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void AddAndChangeHoldingItem(int32 ItemId, bool bWithMotion, int32 addNum, bool bCheckRingSlot, bool bCheckBackpack, bool bCheckImportant);
    
};

