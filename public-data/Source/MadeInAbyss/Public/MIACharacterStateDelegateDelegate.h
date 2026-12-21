#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIACharacterStateDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FMIACharacterStateDelegate, FGameplayTagContainer, Tags, FGameplayTagContainer, addRemoveTags);

