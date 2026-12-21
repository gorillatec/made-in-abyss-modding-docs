#include "MIAEventMarkingPointInfo.h"

FMIAEventMarkingPointInfo::FMIAEventMarkingPointInfo() {
    this->Location = FVector::ZeroVector;
    this->EventType = EMappingEventType::MET_None;
    this->EventId = 0;
    this->SubIndex = 0;
    this->QuestId = 0;
    this->MapId = 0;
    this->bShowLocation = false;
}

