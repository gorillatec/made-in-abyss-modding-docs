#include "MIAMonsterInfomation.h"

FMIAMonsterInfomation::FMIAMonsterInfomation() {
    this->ID = 0;
    this->Rank = EMonsterRank::MR_Enemy;
    this->PhysicalStrength = 0.00f;
    this->DefensePower = 0.00f;
    this->BambooShootTime = 0;
    this->DamageSmall = 0.00f;
    this->DamageMedium = 0.00f;
    this->AgentSize = 0;
    this->SpawnSize = 0.00f;
    this->ExperiencePoint = 0;
    this->AdjustmentExperiencePoint = 0;
    this->DegreeOfRisk = 0;
    this->CollectIndex = 0;
    this->AnalysisTime = 0.00f;
}

