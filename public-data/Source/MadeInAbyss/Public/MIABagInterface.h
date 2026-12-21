#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "EItemKind.h"
#include "MIAItem.h"
#include "MIAListItem.h"
#include "MIABagInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIABagInterface : public UInterface {
    GENERATED_BODY()
};

class MADEINABYSS_API IMIABagInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void UpdateBackpackWeight();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SetWeightIncreaseRate(const float Value);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    TArray<FMIAItem> OperateAddItems(const TArray<FMIAItem>& List, const bool bOperate);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsHaveItemKind(const EItemKind InKind) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsHaveItem(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsExpandHaveItemKind(const EItemKind InKind, const int32 InWork) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    float GetWeight() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    float GetMaxWeight() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    int32 GetMaxCapacity() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    TArray<FMIAItem> GetItems() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    TArray<FMIAListItem> GetItemListOfKind(const EItemKind InKind) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    TArray<FMIAItem> GetItemIdList(const EItemKind InKind) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FMIAItem GetItemByIndex(const int32 Index) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    int32 GetHaveItemNumExcEqWork(const int32 ItemId) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    int32 GetHaveItemNum(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    int32 GetDurableItemIndex(const int32 ItemId) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    int32 GetCapacity() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    int32 GetBagId() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool ForcedAddItems(const TArray<FMIAItem>& List);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool ForcedAddItem(const FMIAItem& InItem);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void DumpItems() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool DeleteItem(const int32 Index, const int32 Num);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    int32 DecItemByIdExcEqWork(const int32 ItemId, const int32 Num);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    int32 DecItemById(const int32 ID, const int32 Num);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool DecDurableValue(const int32 ItemId, const float Value);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    int32 CanStorageItem(const TArray<FMIAItem>& List, const int32 RemoveIdx) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool CanAddItems(const TArray<FMIAItem>& List);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool CanAddItem(const int32 ID, const int32 Num) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool CanAddEvenOneItem(const TArray<FMIAItem>& List);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void AllDeleteItem();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool AddMIAItem(const FMIAItem& InItem);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool AddItems(const TArray<FMIAItem>& List);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool AddItem(const int32 ID, const int32 Num, const int32 Value);
    
};

