#pragma once
#include "CoreMinimal.h"
#include "ECharaStatusKind.h"
#include "MIAChangeSubGaugeDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_TwoParams(FMIAChangeSubGaugeDelegate, ECharaStatusKind, Kind, float, Value);

