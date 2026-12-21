#pragma once
#include "CoreMinimal.h"
#include "MIALoadCompletedDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIALoadCompletedDelegate, bool, bSuccess);

