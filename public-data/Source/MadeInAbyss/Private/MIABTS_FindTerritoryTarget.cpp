#include "MIABTS_FindTerritoryTarget.h"

UMIABTS_FindTerritoryTarget::UMIABTS_FindTerritoryTarget() {
    this->NodeName = TEXT("\x30C6\x30EA\x30C8\x30EA\x30FC\x5185\x306E\x653B\x6483\x5BFE\x8C61\x30C1\x30A7\x30C3\x30AF");
    this->bPlayerOnly = false;
    this->RadiusMin = 0.00f;
    this->RadiusMax = 0.00f;
    this->HalfAngle = 0.00f;
    this->BackWeight = 0.50f;
    this->RetargetWeight = 0.70f;
    this->RadiusOffset = 0.00f;
    this->ServiceIndex = 0;
}


