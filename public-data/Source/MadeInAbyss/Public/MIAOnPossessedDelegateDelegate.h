#pragma once
#include "CoreMinimal.h"
#include "MIAOnPossessedDelegateDelegate.generated.h"

class APawn;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIAOnPossessedDelegate, APawn*, newPawn);

