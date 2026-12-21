#include "MIAMarkingPointInfo.h"

FMIAMarkingPointInfo::FMIAMarkingPointInfo() {
    this->Location = FVector::ZeroVector;
    this->MappingPointType = EMappingPointType::MPT_None;
    this->PointIndex = 0;
    this->bUndiscovered = false;
    this->GoToMapId = 0;
    this->GoToMapPoint = 0;
    this->Gimmick = NULL;
    this->StampType = EMappingStampType::MST_None;
    this->QuestId = 0;
}

