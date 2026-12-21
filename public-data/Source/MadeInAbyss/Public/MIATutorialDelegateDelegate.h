#pragma once
#include "CoreMinimal.h"
#include "MIATutorialDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIATutorialDelegate, int32, ID);

