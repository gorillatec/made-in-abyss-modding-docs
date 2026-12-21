#pragma once
#include "CoreMinimal.h"
#include "MIASeekerBoolDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIASeekerBoolDelegate, bool, flag);

