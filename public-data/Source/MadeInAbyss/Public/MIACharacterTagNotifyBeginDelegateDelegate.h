#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIACharacterTagNotifyBeginDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FMIACharacterTagNotifyBeginDelegate, FGameplayTagContainer, Tags, float, Duration);

