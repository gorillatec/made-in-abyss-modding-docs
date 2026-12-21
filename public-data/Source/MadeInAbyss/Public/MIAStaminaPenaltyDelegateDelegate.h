#pragma once
#include "CoreMinimal.h"
#include "MIAStaminaPenaltyDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIAStaminaPenaltyDelegate, bool, bFlag);

