#pragma once
#include "CoreMinimal.h"
#include "ESettingMotionKind.h"
#include "MIAStatusMotionDelegateDelegate.generated.h"

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIAStatusMotionDelegate, ESettingMotionKind, Motion);

