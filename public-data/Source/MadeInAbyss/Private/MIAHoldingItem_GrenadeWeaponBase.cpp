#include "MIAHoldingItem_GrenadeWeaponBase.h"
#include "MIATimedDeviceComponent.h"

AMIAHoldingItem_GrenadeWeaponBase::AMIAHoldingItem_GrenadeWeaponBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->TimedDeviceComponent = CreateDefaultSubobject<UMIATimedDeviceComponent>(TEXT("TimedDeviceComponent"));
}


