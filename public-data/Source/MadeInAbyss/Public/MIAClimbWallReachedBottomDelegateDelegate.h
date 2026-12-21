#pragma once
#include "CoreMinimal.h"
#include "MIAClimbWallReachedBottomDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIAClimbWallReachedBottomDelegate, int32, floorType);

