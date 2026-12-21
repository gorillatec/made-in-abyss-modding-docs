#include "MIAMarkingStampInfo.h"

FMIAMarkingStampInfo::FMIAMarkingStampInfo() {
    this->Location = FVector::ZeroVector;
    this->MapId = 0;
    this->StampType = EMappingStampType::MST_None;
}

