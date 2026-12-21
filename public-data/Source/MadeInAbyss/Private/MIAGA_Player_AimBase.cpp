#include "MIAGA_Player_AimBase.h"

UMIAGA_Player_AimBase::UMIAGA_Player_AimBase() {
    this->bDisableFootIK = false;
    this->bForceCloseRingMenu = true;
    this->bEndAbilityWhenClosedRingMenu = true;
    this->bNotAllowEquip = true;
    this->RefWeapon = NULL;
    this->InitialSpeed = 10000.00f;
    this->MinSpreadDegree = 1.00f;
    this->MaxSpreadDegree = 8.00f;
    this->Crosshair_MaxSpreadUnit = 96.00f;
    this->Crosshair_DecreaseSpreadTime = 1.20f;
    this->CrosshairModifier_InputMove = 1.00f;
    this->CrosshairModifier_TurnAxis = 2.00f;
    this->CrosshairModifier_MouseAxis = 1.00f;
    this->bAimDownSight = true;
    this->bEnableCrosshairSpread = true;
    this->PredictHitEnemy = false;
    this->ParabolicHeightOffset = 20.00f;
    this->DefaultBulletClass = NULL;
    this->bWeaponBrokenEnd = false;
    this->BulletClass = NULL;
}

void UMIAGA_Player_AimBase::UpdateTargetLocation() {
}

void UMIAGA_Player_AimBase::UpdateCrosshair(float deltaTime) {
}

void UMIAGA_Player_AimBase::OnStateStarted(FGameplayTagContainer Tags, FGameplayTagContainer addedTags) {
}

void UMIAGA_Player_AimBase::OnStateEnded(FGameplayTagContainer Tags, FGameplayTagContainer removedTags) {
}

void UMIAGA_Player_AimBase::OnNockedArrow() {
}

void UMIAGA_Player_AimBase::OnActionAimStart_End() {
}

void UMIAGA_Player_AimBase::OnActionAimEnd_End() {
}

void UMIAGA_Player_AimBase::Firing() {
}



bool UMIAGA_Player_AimBase::BP_OnTick(float deltaTime) {
    return false;
}










