#pragma once
#include "CoreMinimal.h"
#include "EAbnormalState.h"
#include "MIAPlayerDetrimentalEffectDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIAPlayerDetrimentalEffectDelegate, EAbnormalState, State);

