#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "EItemKind.h"
#include "MIAMenuItemInfo.h"
#include "MIAMenuItemListInfomation.h"
#include "MIAPresentControl.generated.h"

class UMIACharacterStatus;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAPresentControl : public UObject {
    GENERATED_BODY()
public:
    UMIAPresentControl();

    UFUNCTION(BlueprintCallable)
    void Initialize(UMIACharacterStatus* InStatus, UObject* InBackPack, const bool bInIsAbys);
    
    UFUNCTION(BlueprintCallable)
    TArray<FMIAMenuItemInfo> GetItems(const EItemKind InKind, const int32 InWork);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetCarryEquipSlot(const int32 ItemId) const;
    
    UFUNCTION(BlueprintCallable)
    bool DeleteItem(const FMIAMenuItemInfo& InItem);

private:
    UPROPERTY(Transient)
    UMIAMenuItemListInfomation* PresentList = nullptr;
};

