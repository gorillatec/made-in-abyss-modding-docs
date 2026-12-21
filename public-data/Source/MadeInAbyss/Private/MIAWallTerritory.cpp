#include "MIAWallTerritory.h"
#include "MIAPlayerBase.h"

AMIAWallTerritory::AMIAWallTerritory(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bIsPlayerInside = false;
}

void AMIAWallTerritory::OnActorOverlapEnd(AActor* OverlappedActor, AActor* OtherActor) {
    if (Cast<AMIAPlayerBase>(OtherActor)) bIsPlayerInside = false;
}

void AMIAWallTerritory::OnActorOverlapBegin(AActor* OverlappedActor, AActor* OtherActor) {
    if (Cast<AMIAPlayerBase>(OtherActor)) bIsPlayerInside = true;
}

bool AMIAWallTerritory::IsPlayerInside() const {
    return bIsPlayerInside;
}


