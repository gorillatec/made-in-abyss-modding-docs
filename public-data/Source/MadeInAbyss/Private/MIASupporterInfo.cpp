#include "MIASupporterInfo.h"

FMIASupporterInfo::FMIASupporterInfo() {
    this->ID = 0;
    this->CharaID = 0;
    this->Gender = EGender::ECG_Male;
    this->Whistle = EWhistleRank::WR_None;
    this->ExplorerLevel = 0;
    this->AdjustLife = 0.00f;
    this->AdjustOffensive = 0.00f;
    this->AdjustDefensive = 0.00f;
    this->Agility = 0.00f;
    this->EnemyAttackWaitRate = 0;
    this->AvoidancePriority = 0;
    this->Fires = 0;
    this->BlurRadius = 0.00f;
    this->bWeaknessAim = false;
}

