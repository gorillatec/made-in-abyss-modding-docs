#pragma once
#include "CoreMinimal.h"
#include "MIASystemSaveCompletedDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIASystemSaveCompletedDelegate, bool, bSuccess);

