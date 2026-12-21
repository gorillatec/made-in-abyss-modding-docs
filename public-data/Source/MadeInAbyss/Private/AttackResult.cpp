#include "AttackResult.h"

FAttackResult::FAttackResult() {
    this->Damage = 0.00f;
    this->bCritical = false;
    this->bWeak = false;
    this->bBluePoison = false;
    this->bRedPoison = false;
    this->bTamaPoison = false;
    this->bNumbness = false;
    this->WeaponKind = EWeaponKind::WK_Not;
}

