#include "MIAEnemyAIController.h"
#include "MIAEnemyBase.h"
#include "MIASpawnBase.h"
#include "Kismet/GameplayStatics.h"
#include "GameFramework/Pawn.h"

AMIAEnemyAIController::AMIAEnemyAIController(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
}

void AMIAEnemyAIController::SetTerritoryLocation(const FVector Location) {
    TerritoryCenter = Location;
}

bool AMIAEnemyAIController::PlayerIsInsideTerritory() const {
    const auto* Enemy = Cast<AMIAEnemyBase>(OwnerPawn);
    return Enemy && Enemy->OwnerSpawner && Enemy->OwnerSpawner->bPlayerIsInside;
}

bool AMIAEnemyAIController::NearCheckFromVector(float Length, bool bPlayerOnly, const TArray<FVector> Vectors) {
    auto* Actor = bPlayerOnly ? UGameplayStatics::GetPlayerPawn(this,0) : GetPawn();
    if (!Actor) return false;
    for (auto Point : Vectors) if (FVector::DistSquared(Actor->GetActorLocation(),Point) <= Length * Length) return true;
    return false;
}

bool AMIAEnemyAIController::IsTerritoryInside(const FVector Target, float Offset) const {
    return (Target - TerritoryCenter).Size2D() <= Offset + TerritoryRadius &&
        Target.Z >= TerritoryCenter.Z && Target.Z <= TerritoryCenter.Z + TerritoryHeight;
}

float AMIAEnemyAIController::GetTerritoryRadius() const {
    return TerritoryRadius;
}

FVector AMIAEnemyAIController::GetTerritoryLocation() const {
    return TerritoryCenter;
}

float AMIAEnemyAIController::GetTerritoryHeight() const {
    return TerritoryHeight;
}


