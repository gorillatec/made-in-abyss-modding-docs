#include "MIAGA_Player_AbyssCursing_Anesthesia.h"

UMIAGA_Player_AbyssCursing_Anesthesia::UMIAGA_Player_AbyssCursing_Anesthesia() {
    this->ParticleTemplate = NULL;
    this->CharaFadeOutStartTime = 0.00f;
    this->CharaFadeOutDurationTime = 3.00f;
    this->SpawnedParticle = NULL;
}

void UMIAGA_Player_AbyssCursing_Anesthesia::OnTick(float deltaTime) {
}

void UMIAGA_Player_AbyssCursing_Anesthesia::CharaFade_OnFinished() {
}


