#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIAGAOnReceivedTagsNotifyDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIAGAOnReceivedTagsNotifyDelegate, const FGameplayTagContainer&, Tags);

