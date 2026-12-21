#include "MIASupporterVoiceInfo.h"

FMIASupporterVoiceInfo::FMIASupporterVoiceInfo() {
    this->Kind = ESupporterVoiceKind::Wait;
    this->CharaID = 0;
    this->bIsHelloMode = false;
    this->bPcStateVoice = false;
    this->bIsRepeat = false;
    this->bManyTimes = false;
    this->Rate = 0;
    this->VoiceNo = 0;
    this->LinkVoiceNo = 0;
}

