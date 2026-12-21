#include "MIAGA_Player_LockOn.h"

UMIAGA_Player_LockOn::UMIAGA_Player_LockOn() {
    this->TargetActor = NULL;
    this->TargetSearchRange = 1500.00f;
    this->TargetFOV = 90.00f;
    this->TargetMarkerClass = NULL;
    this->TargetMarker = NULL;
}

void UMIAGA_Player_LockOn::RightTarget() {
}

void UMIAGA_Player_LockOn::OnTick(float deltaTime) {
}

void UMIAGA_Player_LockOn::OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo) {
}

void UMIAGA_Player_LockOn::LeftTarget() {
}


