#pragma once
#include "CoreMinimal.h"
#include "EMIAComboAttackType.h"
#include "MIASeekerComboStartDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIASeekerComboStartDelegate, EMIAComboAttackType, atkType);

