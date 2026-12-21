#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItem_DeviceInterface.h"
#include "MIAHoldingItem_RangedWeaponBase.h"
#include "MIAHoldingItem_GrenadeWeaponBase.generated.h"

class UMIATimedDeviceComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_GrenadeWeaponBase : public AMIAHoldingItem_RangedWeaponBase, public IMIAHoldingItem_DeviceInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIATimedDeviceComponent* TimedDeviceComponent;
    
    AMIAHoldingItem_GrenadeWeaponBase(const FObjectInitializer& ObjectInitializer);


    // Fix for true pure virtual functions not being implemented
};

