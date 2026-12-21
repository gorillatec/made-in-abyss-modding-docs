#include "MIAGA_Player_Cooking.h"

UMIAGA_Player_Cooking::UMIAGA_Player_Cooking() {
    this->bDisableFootIK = false;
    this->bWantUnequipHoldingItem = true;
    this->bWantEquipHoldingItem = true;
    this->bDisableMove = true;
    this->bForceCloseRingMenu = true;
    this->Montage = NULL;
    this->StoveClass = NULL;
    this->CookedFoodInfoSet = NULL;
    this->CookingTime = 6.00f;
    this->CookedItemId = 6010;
    this->RefCamera = NULL;
    this->RefCutsceneCamera = NULL;
    this->RefCookingCamera = NULL;
    this->SpawnedStove = NULL;
    this->SpawnedCookedFood = NULL;
    this->SpawnedCineCamera = NULL;
    this->CurrentPlayMontageTask = NULL;
}

void UMIAGA_Player_Cooking::OnTick(float deltaTime) {
}

void UMIAGA_Player_Cooking::OnPlayMontageFailed() {
}

void UMIAGA_Player_Cooking::OnPlayMontageCompleted() {
}

void UMIAGA_Player_Cooking::OnExpiredFadeInWait() {
}

void UMIAGA_Player_Cooking::OnExpiredCookingTime() {
}

int32 UMIAGA_Player_Cooking::GetCurrentFoodId() const {
    return 0;
}

EMIACookingEffectType UMIAGA_Player_Cooking::GetCurrentEffectType() const {
    return EMIACookingEffectType::NoEffect;
}




