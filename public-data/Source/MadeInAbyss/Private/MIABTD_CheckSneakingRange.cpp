#include "MIABTD_CheckSneakingRange.h"

UMIABTD_CheckSneakingRange::UMIABTD_CheckSneakingRange() {
    this->NodeName = TEXT("\x8DDD\x96E2\x30C1\x30A7\x30C3\x30AF(\x30B9\x30CB\x30FC\x30AD\x30F3\x30B0\x5BFE\x5FDC\x7248)");
    this->AcceptableDistance = 300.00f;
    this->bDistance2D = true;
    this->bIncludeCapsuleRadius = true;
}


