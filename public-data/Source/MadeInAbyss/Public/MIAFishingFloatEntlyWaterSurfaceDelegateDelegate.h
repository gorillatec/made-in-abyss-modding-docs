#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "MIAFishingFloatEntlyWaterSurfaceDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FMIAFishingFloatEntlyWaterSurfaceDelegate, const FVector&, Loc, const FRotator&, rot);

