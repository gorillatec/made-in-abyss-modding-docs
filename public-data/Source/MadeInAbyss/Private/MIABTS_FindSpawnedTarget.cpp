#include "MIABTS_FindSpawnedTarget.h"

UMIABTS_FindSpawnedTarget::UMIABTS_FindSpawnedTarget() {
    this->NodeName = TEXT("\x6307\x5B9A\x30B9\x30DD\x30CA\x30FC\x5185\x306E\x5BFE\x8C61\x30C1\x30A7\x30C3\x30AF");
    this->RadiusMin = 0.00f;
    this->RadiusMax = 300.00f;
    this->Priority = ETargettingPriority::Distance;
}


