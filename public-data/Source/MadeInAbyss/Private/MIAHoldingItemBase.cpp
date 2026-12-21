#include "MIAHoldingItemBase.h"
#include "Components/ArrowComponent.h"
#include "Components/SkeletalMeshComponent.h"
#include "Components/StaticMeshComponent.h"
#include "UCelCharaComponent.h"

AMIAHoldingItemBase::AMIAHoldingItemBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->RootComponent = CreateDefaultSubobject<UArrowComponent>(TEXT("Arrow"));
    this->ArrowComponent = (UArrowComponent*)RootComponent;
    this->SkeletalMeshComponent = CreateDefaultSubobject<USkeletalMeshComponent>(TEXT("SkeletalMesh"));
    this->StaticMeshComponent = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("StaticMesh"));
    this->UCelCharaComponent = CreateDefaultSubobject<UUCelCharaComponent>(TEXT("UCelCharaComponent"));
    this->Capacity = 0.00f;
    this->MaxCapacity = 0.00f;
    this->bInvalid = false;
    this->bHide = false;
    this->SoundAsset = NULL;
    this->SkeletalMeshComponent->SetupAttachment(RootComponent);
    this->StaticMeshComponent->SetupAttachment(RootComponent);
}

void AMIAHoldingItemBase::SetGenericPurposeInteger(int32 idx, int32 Val) {
    if (idx >= 0 && idx < 4) GenericValues[idx] = Val;
}

void AMIAHoldingItemBase::SetCapacity(float inCapacity) {
    Capacity = MaxCapacity < inCapacity ? MaxCapacity : inCapacity;
}

int32 AMIAHoldingItemBase::Reload() {
    return 0;
}

UAudioComponent* AMIAHoldingItemBase::PlaySe(int32 ID, FVector Location) {
    return NULL;
}

bool AMIAHoldingItemBase::IsLoadedBullet() const {
    return false;
}

bool AMIAHoldingItemBase::IsEmpty() const {
    return false;
}

void AMIAHoldingItemBase::Invalidate(bool flg) {
    bInvalid = flg;
    SetActorHiddenInGame(bHide || bInvalid);
}

void AMIAHoldingItemBase::Hide(bool flg) {
    bHide = flg;
    SetActorHiddenInGame(bHide || bInvalid);
}

float AMIAHoldingItemBase::GetMaxCapacity() const {
    return 0.0f;
}

FGameplayTag AMIAHoldingItemBase::GetItemTag() const {
    return HeldItemTag;
}

int32 AMIAHoldingItemBase::GetItemId() const {
    return HeldItemId;
}

int32 AMIAHoldingItemBase::GetGenericPurposeInteger(int32 idx) const {
    return idx >= 0 && idx < 4 ? GenericValues[idx] : 0;
}

float AMIAHoldingItemBase::GetCapacity() const {
    return 0.0f;
}

void AMIAHoldingItemBase::ConsumeBullet() {
}

bool AMIAHoldingItemBase::CanReload() const {
    return false;
}










