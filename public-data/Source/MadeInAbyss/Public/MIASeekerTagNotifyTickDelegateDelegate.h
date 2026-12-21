#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIASeekerTagNotifyTickDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FMIASeekerTagNotifyTickDelegate, FGameplayTagContainer, Tags, float, deltaTime);

