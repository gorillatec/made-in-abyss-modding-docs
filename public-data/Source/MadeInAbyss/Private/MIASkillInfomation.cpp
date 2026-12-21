#include "MIASkillInfomation.h"

FMIASkillInfomation::FMIASkillInfomation() {
    this->ID = 0;
    this->Category = ESkillCategory::SKC_None;
    this->SubCategory = ESkillSubCategory::SSC_None;
    this->NeedWhistle = EWhistleRank::WR_None;
    this->NeedPoint = 0;
    this->EffectId = 0;
    this->EffectValue = 0.00f;
}

