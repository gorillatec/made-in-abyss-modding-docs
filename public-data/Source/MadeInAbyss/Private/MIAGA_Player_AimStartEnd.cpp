#include "MIAGA_Player_AimStartEnd.h"

UMIAGA_Player_AimStartEnd::UMIAGA_Player_AimStartEnd() {
    this->bDisableFootIK = false;
    this->NormalIdleToAimMontage = NULL;
    this->bSkillPlayRate = false;
    this->PlayMontage = NULL;
}

void UMIAGA_Player_AimStartEnd::OnPlayMontageCompleted() {
}


