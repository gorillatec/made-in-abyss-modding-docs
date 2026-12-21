#include "MIAGA_Player_AbyssCursing_Bleeding.h"

UMIAGA_Player_AbyssCursing_Bleeding::UMIAGA_Player_AbyssCursing_Bleeding() {
    this->BloodDecalSpawnDelayRandomMin = 0.20f;
    this->BloodDecalSpawnDelayRandomMax = 0.40f;
    this->StartScale = 0.20f;
    this->SpreadTime = 1.00f;
    this->EasingFunc = EEasingFunc::CircularOut;
}

void UMIAGA_Player_AbyssCursing_Bleeding::OnTick(float deltaTime) {
}


