#include "MIASeekerLoadedLayeredBlend.h"

FMIASeekerLoadedLayeredBlend::FMIASeekerLoadedLayeredBlend() {
    this->IdleBS = NULL;
    this->IdleWalkBS = NULL;
    this->IdleRunBS = NULL;
    this->IdleOverweightBS = NULL;
    this->BoringIdle = NULL;
    this->Montage = NULL;
    this->BlendType = EMIASeekerLayeredBlendType::None;
}

