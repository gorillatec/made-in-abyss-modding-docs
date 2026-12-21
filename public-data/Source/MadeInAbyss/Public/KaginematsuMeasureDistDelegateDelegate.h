#pragma once
#include "CoreMinimal.h"
#include "KaginematsuMeasureDistDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FKaginematsuMeasureDistDelegate, float, dist);

