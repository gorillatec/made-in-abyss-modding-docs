#pragma once
#include "CoreMinimal.h"
#include "MIASaveCompletedDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIASaveCompletedDelegate, bool, bSuccess);

