#pragma once
#include "CoreMinimal.h"
#include "MIARisingLoadDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIARisingLoadDelegate, bool, bFlag);

