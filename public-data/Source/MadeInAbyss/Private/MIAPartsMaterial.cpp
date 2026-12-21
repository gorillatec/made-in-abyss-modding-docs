#include "MIAPartsMaterial.h"

FMIAPartsMaterial::FMIAPartsMaterial() {
    this->ShadowColor = FLinearColor(0.f,0.f,0.f,0.f);
    this->RimLightColor = FLinearColor(0.f,0.f,0.f,0.f);
    this->BaseColor = FLinearColor(0.f,0.f,0.f,0.f);
    this->TargetType = EMIAPartsMaterialTargetType::Unknown;
}

