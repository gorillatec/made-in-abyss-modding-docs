#include "MIACharacterInfomation.h"

FMIACharacterInfomation::FMIACharacterInfomation() {
    this->ID = 0;
    this->Index = 0;
    this->SortId = 0;
    this->IconId = 0;
    this->Whistle = EWhistleRank::WR_None;
    this->PreferTaste = EPreferTaste::PT_Unset;
    this->PreferMaterial = EPreferMaterial::PMA_Unset;
    this->PreferMethod = EPreferMethod::PME_Unset;
}

