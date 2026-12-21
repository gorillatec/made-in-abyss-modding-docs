#include "MIAGA_Player_AimOffset_Bow.h"

UMIAGA_Player_AimOffset_Bow::UMIAGA_Player_AimOffset_Bow() {
    this->LoopCount_Before = 3;
    this->LoopCount_After = 1;
    this->RedrawWaitTime = 0.50f;
    this->IdleToAimMontage = NULL;
}

void UMIAGA_Player_AimOffset_Bow::OnExpiredRedrawWaitTime() {
}


