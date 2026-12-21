#pragma once
#include "CoreMinimal.h"
#include "ESkillKind.h"
#include "MIASkillRankUpDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIASkillRankUpDelegate, ESkillKind, Kind);

