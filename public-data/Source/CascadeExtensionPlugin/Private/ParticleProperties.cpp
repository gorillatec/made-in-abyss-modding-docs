#include "ParticleProperties.h"

FParticleProperties::FParticleProperties() {
    this->Velocity = FVector::ZeroVector;
    this->Size = FVector::ZeroVector;
    this->Location = FVector::ZeroVector;
    this->Color = FLinearColor(0.f,0.f,0.f,0.f);
    this->ParticleId = 0;
    this->RelativeTime = 0.00f;
    this->Rotation = 0.00f;
    this->RotationRate = 0.00f;
}

