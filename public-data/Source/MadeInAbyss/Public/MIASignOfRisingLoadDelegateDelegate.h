#pragma once
#include "CoreMinimal.h"
#include "MIASignOfRisingLoadDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIASignOfRisingLoadDelegate, int32, Step);

