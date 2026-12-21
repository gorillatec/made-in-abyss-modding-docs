#pragma once
#include "CoreMinimal.h"
#include "MIATimedDeviceOnStartedDelegateDelegate.generated.h"

class UParticleSystemComponent;

UDELEGATE(BlueprintCallable) DECLARE_DYNAMIC_MULTICAST_DELEGATE_OneParam(FMIATimedDeviceOnStartedDelegate, UParticleSystemComponent*, takeOverParticle);

