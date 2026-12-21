#include "MIACharacterAttribute.h"

FMIACharacterAttribute::FMIACharacterAttribute() {
    this->NameLanguage = 0;
    this->VoiceBank = 0;
    this->Whistle = EWhistleRank::WR_None;
    this->bSecondWhistle = false;
}

