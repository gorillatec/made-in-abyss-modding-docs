#include "MIAGA_Player_RopeClimb_Jump.h"
#include "MIAPlayerBase.h"

UMIAGA_Player_RopeClimb_Jump::UMIAGA_Player_RopeClimb_Jump() {
    this->bWantUnequipHoldingItem = true;
    this->bWantEquipHoldingItem = true;
    this->bForceCloseRingMenu = true;
    this->bSatietyCheck = true;
    this->PlayMontage = NULL;
}

void UMIAGA_Player_RopeClimb_Jump::OnBlendOut() {
    if (RefPlayer) RefPlayer->RemoveGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("Flag.Player.Rope.Jumped"),false));
    if (IsActive()) K2_EndAbility();
}


