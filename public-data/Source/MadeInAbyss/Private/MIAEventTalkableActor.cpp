#include "MIAEventTalkableActor.h"

AMIAEventTalkableActor::AMIAEventTalkableActor(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->UUID = -1;
    this->bIsHided = false;
}

void AMIAEventTalkableActor::SetHide_Implementation(bool bHide) {
    bIsHided = bHide;
    SetActorHiddenInGame(bHide);
    SetActorEnableCollision(!bHide);
}


