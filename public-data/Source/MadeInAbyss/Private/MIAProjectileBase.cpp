#include "MIAProjectileBase.h"

AMIAProjectileBase::AMIAProjectileBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->Tags.AddDefaulted(1);
    this->ID = 0;
    this->OwnerId = 0;
    this->bNeedCopyMesh = true;
    this->bCanDoDamage = true;
    this->bShotgun = false;
    this->SpawnGimmickClass = NULL;
}


