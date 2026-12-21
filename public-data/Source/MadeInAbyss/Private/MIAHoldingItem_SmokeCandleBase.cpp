#include "MIAHoldingItem_SmokeCandleBase.h"

AMIAHoldingItem_SmokeCandleBase::AMIAHoldingItem_SmokeCandleBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->GimmickClass = NULL;
}

void AMIAHoldingItem_SmokeCandleBase::OnEndOverlap(UPrimitiveComponent* OverlappedComp, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex) {
}

void AMIAHoldingItem_SmokeCandleBase::OnBeginOverlap(UPrimitiveComponent* OverlappedComp, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult) {
}


