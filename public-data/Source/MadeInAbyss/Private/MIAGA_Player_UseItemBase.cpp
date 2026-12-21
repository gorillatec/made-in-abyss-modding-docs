#include "MIAGA_Player_UseItemBase.h"

UMIAGA_Player_UseItemBase::UMIAGA_Player_UseItemBase() {
    this->bDisableFootIK = false;
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->bNotAllowEquip = true;
    this->PostEffectDelayTime = 0.60f;
    this->PlayMontage = NULL;
}

void UMIAGA_Player_UseItemBase::OnStateEnded(FGameplayTagContainer Tags, FGameplayTagContainer removedTags) {
}

void UMIAGA_Player_UseItemBase::OnPlayMontageFailed() {
}

void UMIAGA_Player_UseItemBase::OnPlayMontageCompleted() {
}


