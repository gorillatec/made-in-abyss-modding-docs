#pragma once
#include "CoreMinimal.h"
#include "MIAMenuItemInfo.h"
#include "MIAAsyncSortMenuItemsDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIAAsyncSortMenuItemsDelegate, const TArray<FMIAMenuItemInfo>&, Items);

