#include "MIARopeBase.h"
#include "MIACableComponent.h"

AMIARopeBase::AMIARopeBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->RootComponent = CreateDefaultSubobject<UMIACableComponent>(TEXT("CableFirst"));
    this->CableFirst = (UMIACableComponent*)RootComponent;
    this->CableMiddle = CreateDefaultSubobject<UMIACableComponent>(TEXT("CableMiddle"));
    this->CableSecond = CreateDefaultSubobject<UMIACableComponent>(TEXT("CableSecond"));
    this->bGrabbed = false;
    this->bUpdatedCableLocAndLen = false;
    this->AttachComponent = NULL;
    this->AttachDummyRope = NULL;
    this->PerMaterialLength = 30.00f;
    this->PullRopeClass = NULL;
    this->PullRope = NULL;
}

void AMIARopeBase::UpdateTileMaterial() {
}

void AMIARopeBase::UpdateCableLocationAndLength() {
}

void AMIARopeBase::Setup(bool bNewSetup) {
}

void AMIARopeBase::SetUnusedRope(bool bNewSetup) {
}

void AMIARopeBase::SetProperLength(UMIACableComponent* cable) {
}

void AMIARopeBase::Remove(bool bImmediate) {
}

void AMIARopeBase::OnReleaseRope() {
}

void AMIARopeBase::OnCatchRope() {
}

void AMIARopeBase::GetStartEndLocation(UMIACableComponent* cable, FVector& outStartLoc, FVector& outEndLoc) const {
}

float AMIARopeBase::GetFirstRopeLength() const {
    return 0.0f;
}

void AMIARopeBase::Enabled(bool bEnable) {
}

void AMIARopeBase::Disabled(bool bDisable) {
}

void AMIARopeBase::DetachFrom() {
}

void AMIARopeBase::AttachTo() {
}


