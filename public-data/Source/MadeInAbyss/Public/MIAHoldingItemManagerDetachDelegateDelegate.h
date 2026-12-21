#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItemInfo.h"
#include "MIAHoldingItemManagerDetachDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIAHoldingItemManagerDetachDelegate, const FMIAHoldingItemInfo&, detachItemInfo);

