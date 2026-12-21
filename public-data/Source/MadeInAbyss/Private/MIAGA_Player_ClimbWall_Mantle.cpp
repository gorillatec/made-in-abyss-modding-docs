#include "MIAGA_Player_ClimbWall_Mantle.h"

UMIAGA_Player_ClimbWall_Mantle::UMIAGA_Player_ClimbWall_Mantle() {
    this->bWantUnequipHoldingItem = true;
    this->bWantEquipHoldingItem = true;
    this->bForceCloseRingMenu = true;
    this->RefClimbWallComponent = NULL;
}

void UMIAGA_Player_ClimbWall_Mantle::RestoreBehavior(bool bOnlyRestoreWeather) {
}

void UMIAGA_Player_ClimbWall_Mantle::InitBehavior() {
}


