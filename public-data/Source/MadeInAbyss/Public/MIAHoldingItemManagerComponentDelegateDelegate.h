#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItemInfo.h"
#include "MIAHoldingItemManagerComponentDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FMIAHoldingItemManagerComponentDelegate, const FMIAHoldingItemInfo&, currentItemInfo, const FMIAHoldingItemInfo&, prevItemInfo);

