#pragma once
#include "CoreMinimal.h"
#include "EItemKind.h"
#include "MIASetSettingIndexDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_ThreeParams(FMIASetSettingIndexDelegate, int32, prevId, int32, newId, EItemKind, itemKind);

