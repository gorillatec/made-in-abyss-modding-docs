#pragma once
#include "CoreMinimal.h"
#include "UCelFadeTickDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FUCelFadeTickDelegate, float, deltaTime);

