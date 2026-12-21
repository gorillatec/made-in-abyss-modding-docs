#include "GeomResult.h"

FGeomResult::FGeomResult() {
    this->IP1 = FVector::ZeroVector;
    this->IP0 = FVector::ZeroVector;
    this->T0 = 0.00f;
    this->t1 = 0.00f;
    this->ClampedT0 = 0.00f;
    this->ClampedT1 = 0.00f;
    this->Distance = 0.00f;
    this->TotalRadius = 0.00f;
}

