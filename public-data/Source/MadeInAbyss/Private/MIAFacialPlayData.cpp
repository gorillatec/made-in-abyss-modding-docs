#include "MIAFacialPlayData.h"

FMIAFacialPlayData::FMIAFacialPlayData() {
    this->Curve = NULL;
    this->bEnableTimelineLength = false;
    this->TimelineLength = 0.00f;
    this->bLoop = false;
    this->bAutoRepeat = false;
    this->RepeatIntervalMin = 0.00f;
    this->RepeatIntervalMax = 0.00f;
}

