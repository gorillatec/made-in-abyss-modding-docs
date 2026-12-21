#include "MIAHoldingItem_RangedWeaponBase.h"
#include "Templates/SubclassOf.h"
#include "MIAProjectileBase.h"

AMIAHoldingItem_RangedWeaponBase::AMIAHoldingItem_RangedWeaponBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->MaxRange = 3000.00f;
    this->Crosshair_MinSpreadDegree = 1.00f;
    this->Crosshair_MaxSpreadDegree = 8.00f;
    this->RefCharaStatus = NULL;
    this->LoadedBulletNum = 1;
}

TSubclassOf<AMIAProjectileBase> AMIAHoldingItem_RangedWeaponBase::GetBulletClass(int32 BulletID) const {
    return BulletClasses.FindRef(BulletID);
}


