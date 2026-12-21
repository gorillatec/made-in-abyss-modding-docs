#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintAsyncActionBase.h"
#include "EItemSortKind.h"
#include "EItemSortOrder.h"
#include "MIAAsyncSortMenuItemsDelegateDelegate.h"
#include "MIAMenuItemInfo.h"
#include "MIAAsyncSortMenuItems.generated.h"

class UMIAAsyncSortMenuItems;
class UObject;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAAsyncSortMenuItems : public UBlueprintAsyncActionBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAAsyncSortMenuItemsDelegate Completed;
    
    UMIAAsyncSortMenuItems();

    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static UMIAAsyncSortMenuItems* AsyncSortMenuItems(UObject* WorldContextObject, const TArray<FMIAMenuItemInfo>& InItems, const EItemSortKind InKind, const EItemSortOrder InOrder);

public:
    virtual void Activate() override;

private:
    TArray<FMIAMenuItemInfo> SortedItems;
    EItemSortKind SortBy = EItemSortKind::ISK_Possession;
    bool bDescending = false;
};

