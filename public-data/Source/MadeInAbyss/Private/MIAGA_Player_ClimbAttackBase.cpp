#include "MIAGA_Player_ClimbAttackBase.h"
#include "MIAPlayerBase.h"
#include "MIASeekerMeleeAttackMontageInfoSet.h"

UMIAGA_Player_ClimbAttackBase::UMIAGA_Player_ClimbAttackBase() {
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->bNotAllowEquip = true;
}

void UMIAGA_Player_ClimbAttackBase::OnWeaponBroken() {
    bClimbWeaponBroken = true;
}

UAnimMontage* UMIAGA_Player_ClimbAttackBase::GetMontage() const {
    if (!RefPlayer || !RefPlayer->MeleeAttackMontageInfoSet) return nullptr;
    const auto* Entry = RefPlayer->MeleeAttackMontageInfoSet->Infos.Find(RefPlayer->GetCurrentHoldingItemTag());
    return Entry ? Entry->Montages.FindRef(AttackTag) : nullptr;
}


