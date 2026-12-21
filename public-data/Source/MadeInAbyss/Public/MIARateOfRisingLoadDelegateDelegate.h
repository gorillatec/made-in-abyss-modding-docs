#pragma once
#include "CoreMinimal.h"
#include "MIARateOfRisingLoadDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FMIARateOfRisingLoadDelegate, float, Rate, bool, bForced);

