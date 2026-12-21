#include "ParticleModuleLocationMesh.h"

UParticleModuleLocationMesh::UParticleModuleLocationMesh() {
    this->bSpawnModule = true;
    this->bSupportsRandomSeed = true;
    this->SurfaceMesh = NULL;
    this->EqualTriangeWeight = false;
}

void UParticleModuleLocationMesh::OnCachedActorDestroyed(AActor* DestroyedActor) {
}


