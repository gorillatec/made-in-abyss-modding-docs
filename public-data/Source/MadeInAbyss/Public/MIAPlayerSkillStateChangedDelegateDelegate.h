#pragma once
#include "CoreMinimal.h"
#include "MIAPlayerSkillStateChangedDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FMIAPlayerSkillStateChangedDelegate, int32, skillId, bool, bUnlocked);

