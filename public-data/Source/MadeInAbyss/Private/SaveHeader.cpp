#include "SaveHeader.h"

FSaveHeader::FSaveHeader() {
    this->DateTime = FDateTime(0);
    this->State = 0;
    this->SlotNo = 0;
    this->bIsHelloMode = false;
    this->PlayerLevel = 0;
    this->PlayerWhistle = 0;
    this->PlayLocation = 0;
    this->EventNo = 0;
    this->PlayTime = 0.00f;
    this->PlayCount = 0;
    this->EventProgress = 0;
}

