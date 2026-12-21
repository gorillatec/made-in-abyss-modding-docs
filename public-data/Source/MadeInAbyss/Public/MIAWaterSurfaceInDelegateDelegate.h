#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "MIAWaterSurfaceInDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIAWaterSurfaceInDelegate, FVector, surfaceLoc);

