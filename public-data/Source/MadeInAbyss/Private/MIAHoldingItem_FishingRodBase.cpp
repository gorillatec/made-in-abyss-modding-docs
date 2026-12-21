#include "MIAHoldingItem_FishingRodBase.h"
#include "MIACableComponent.h"

AMIAHoldingItem_FishingRodBase::AMIAHoldingItem_FishingRodBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->FishingLineTopHand = CreateDefaultSubobject<UMIACableComponent>(TEXT("FishingLineTopHand"));
    this->FishingLineHandFloat = CreateDefaultSubobject<UMIACableComponent>(TEXT("FishingLineHandFloat"));
    this->FishingLineFloatHook = CreateDefaultSubobject<UMIACableComponent>(TEXT("FishingLineFloatHook"));
    this->FishingLineTopFloat = CreateDefaultSubobject<UMIACableComponent>(TEXT("FishingLineTopFloat"));
    this->FishingLineForPiranha = CreateDefaultSubobject<UMIACableComponent>(TEXT("FishingLineForPiranha"));
    this->FishingLineForPiranhaFloat = CreateDefaultSubobject<UMIACableComponent>(TEXT("FishingLineForPiranhaFloat"));
    this->FloatActorClass = NULL;
    this->HookActorClass = NULL;
    this->HookedFishActorClass = NULL;
    this->FloatActor = NULL;
    this->HookActor = NULL;
    this->HookedFishActor = NULL;
    this->TmpHookedAIFishActor = NULL;
}

void AMIAHoldingItem_FishingRodBase::OnEntryWaterSurface(const FVector& EntryPoint, const FRotator& surfaceRot) {
}

void AMIAHoldingItem_FishingRodBase::OnClosedRingMenu() {
}

void AMIAHoldingItem_FishingRodBase::Enabled(bool bEnable) {
}

void AMIAHoldingItem_FishingRodBase::Disabled(bool bDisable) {
}


