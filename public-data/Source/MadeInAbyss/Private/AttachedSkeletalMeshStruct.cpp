#include "AttachedSkeletalMeshStruct.h"

FAttachedSkeletalMeshStruct::FAttachedSkeletalMeshStruct() {
    this->OffsetRotation = FRotator::ZeroRotator;
    this->OffsetLocation = FVector::ZeroVector;
    this->Mesh = NULL;
}

