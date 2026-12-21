#include "MIAGA_RegRopeBase.h"

UMIAGA_RegRopeBase::UMIAGA_RegRopeBase() {
    this->RefGimmick = NULL;
    this->RefHelper = NULL;
    this->RefPlayer = NULL;
    this->RefHookPointArrow = NULL;
}

void UMIAGA_RegRopeBase::OnTick(float deltaTime) {
}

void UMIAGA_RegRopeBase::OnStateStarted(FGameplayTagContainer Tags, FGameplayTagContainer addedTags) {
}

void UMIAGA_RegRopeBase::OnStateEnded(FGameplayTagContainer Tags, FGameplayTagContainer removedTags) {
}

void UMIAGA_RegRopeBase::OnExpiredTime() {
}


