#pragma once
#include "CoreMinimal.h"
#include "MIAMontageTickDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIAMontageTickDelegate, float, deltaTime);

