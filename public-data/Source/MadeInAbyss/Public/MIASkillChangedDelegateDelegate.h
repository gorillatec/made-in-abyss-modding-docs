#pragma once
#include "CoreMinimal.h"
#include "MIASkillChangedDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIASkillChangedDelegate, int32, skillId);

