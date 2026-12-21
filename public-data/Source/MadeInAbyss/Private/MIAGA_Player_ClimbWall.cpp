#include "MIAGA_Player_ClimbWall.h"

UMIAGA_Player_ClimbWall::UMIAGA_Player_ClimbWall() {
    this->bDisableCancelAbilityDueToItemSwap = true;
    this->bSatietyCheck = true;
    this->FallDamageCorrectNorm = 600.00f;
    this->FallDamageCorrectExponent = 1.30f;
}

void UMIAGA_Player_ClimbWall::OnStartMantleUp() {
}

void UMIAGA_Player_ClimbWall::OnStartMantleDown() {
}

void UMIAGA_Player_ClimbWall::OnSlipped() {
}

void UMIAGA_Player_ClimbWall::OnReachedBottom(int32 floorType) {
}

void UMIAGA_Player_ClimbWall::OnMoveToFinished() {
}

void UMIAGA_Player_ClimbWall::OnMoveToAlmostArrived() {
}

void UMIAGA_Player_ClimbWall::OnLeftBottom() {
}

void UMIAGA_Player_ClimbWall::OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo) {
}



