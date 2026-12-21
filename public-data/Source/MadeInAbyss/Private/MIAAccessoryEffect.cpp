#include "MIAAccessoryEffect.h"

FMIAAccessoryEffect::FMIAAccessoryEffect() {
    this->ID = 0;
    this->Effect = EAccEffectKind::AEK_None;
    this->Value = 0.00f;
    this->Effect2 = EAccEffectKind::AEK_None;
    this->Value2 = 0.00f;
}

