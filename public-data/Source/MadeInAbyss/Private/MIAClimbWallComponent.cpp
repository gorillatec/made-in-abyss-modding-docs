#include "MIAClimbWallComponent.h"

UMIAClimbWallComponent::UMIAClimbWallComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->TopOffsetZ = -6.00f;
    this->BottomOffsetZ = 30.00f;
    this->ReachHandOffsetY = 40.00f;
    this->ReachHandOffsetZ = 35.00f;
    this->SlippingCheckOffsetY = 10.00f;
    this->CapsuleRadius = 10.00f;
    this->bNeedMoveTo = true;
    this->bApproachBottom = false;
    this->bHoldForwardInput = false;
}

void UMIAClimbWallComponent::OnOwnerCapsuleEndOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex) {
}

void UMIAClimbWallComponent::OnOwnerCapsuleBeginOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult) {
}

void UMIAClimbWallComponent::OnMantleMoveEnd() {
}

void UMIAClimbWallComponent::OnClimbMoveStart() {
}

void UMIAClimbWallComponent::OnClimbMove() {
}

bool UMIAClimbWallComponent::IsLedge() const {
    return false;
}

bool UMIAClimbWallComponent::IsFrontFacingWall() const {
    return false;
}

bool UMIAClimbWallComponent::CheckSlip(bool bForDyno) {
    return false;
}

bool UMIAClimbWallComponent::CheckMantleUp(bool bForDyno) {
    return false;
}

void UMIAClimbWallComponent::BroadcastOnPlayClimbMantleDownMontage() {
}

void UMIAClimbWallComponent::BroadcastClimbingStart() {
}

void UMIAClimbWallComponent::BroadcastClimbingEnd() {
}


