#pragma once
#include "CoreMinimal.h"
#include "MIAGameModePartyInOutDelegateDelegate.generated.h"

class AMIACharacterBase;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIAGameModePartyInOutDelegate, AMIACharacterBase*, chara);

