#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIACharacterTagNotifyEndDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIACharacterTagNotifyEndDelegate, FGameplayTagContainer, Tags);

