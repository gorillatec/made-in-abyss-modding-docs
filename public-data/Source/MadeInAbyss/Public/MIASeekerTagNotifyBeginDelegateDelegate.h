#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIASeekerTagNotifyBeginDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FMIASeekerTagNotifyBeginDelegate, FGameplayTagContainer, Tags, float, Duration);

