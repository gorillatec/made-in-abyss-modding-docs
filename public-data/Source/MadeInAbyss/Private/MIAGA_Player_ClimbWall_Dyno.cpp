#include "MIAGA_Player_ClimbWall_Dyno.h"

UMIAGA_Player_ClimbWall_Dyno::UMIAGA_Player_ClimbWall_Dyno() {
    this->bWantUnequipHoldingItem = true;
    this->bForceCloseRingMenu = true;
    this->bSatietyCheck = true;
    this->DynoUpMontage = NULL;
    this->DynoDownMontage = NULL;
    this->DynoLeftMontage = NULL;
    this->DynoRightMontage = NULL;
    this->RootMotionVelocityScale_Up = 1.00f;
    this->RootMotionVelocityScale_Down = 1.00f;
    this->RootMotionVelocityScale_LR = 1.00f;
    this->RefClimbWallComponent = NULL;
    this->PlayMontage = NULL;
    this->InputDirType = EMIAInputDirectionType::Up;
}

void UMIAGA_Player_ClimbWall_Dyno::OnTick(float deltaTime) {
}

void UMIAGA_Player_ClimbWall_Dyno::OnPlayMontageCompleted() {
}


