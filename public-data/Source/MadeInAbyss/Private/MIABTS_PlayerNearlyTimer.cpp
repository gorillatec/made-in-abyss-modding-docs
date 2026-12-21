#include "MIABTS_PlayerNearlyTimer.h"

UMIABTS_PlayerNearlyTimer::UMIABTS_PlayerNearlyTimer() {
    this->NodeName = TEXT("PC\x8FD1\x63A5\x30BF\x30A4\x30DE\x30FC\x66F4\x65B0");
    this->NearlyDistance = 100.00f;
    this->bDistance2D = false;
    this->bIncludeCapsuleRadius = false;
}


