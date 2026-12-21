#include "MIAPhantomManager.h"
#include "MIAPhantomActor.h"
#include "MIAPlayerBase.h"
#include "Kismet/GameplayStatics.h"
#include "NavigationSystem.h"

AMIAPhantomManager::AMIAPhantomManager(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->FadeOutDistance = 400.00f;
    this->FadeInDistance = 1500.00f;
    this->RelocationDistance = 2500.00f;
    this->VoicePlaybackIntervalMin = 3.00f;
    this->VoicePlaybackIntervalMax = 5.00f;
}

void AMIAPhantomManager::SpawnPhantom() {
    if (bPhantomGroupActive || !MembersList.Num()) return;
    const int32 Index = FMath::RandHelper(MembersList.Num());
    const auto Assets = MembersList[Index].Members;
    if (!Assets.Num()) return;
    for (const auto& Asset : Assets) OnSpawnPhantom(Asset);
    bPhantomGroupActive = true;
    SetActorTickEnabled(true);
}


bool AMIAPhantomManager::GetSpawnLocationAndRotation(FVector& Location, FRotator& Rotation) {
    Location = FVector::ZeroVector;
    Rotation = FRotator::ZeroRotator;
    if (!GetWorld()) return false;
    auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerPawn(this, 0));
    if (!IsValid(Player) || Player->GetIsDead()) return false;
    const FVector Origin = Player->GetActorLocation();
    Rotation.Yaw = FMath::FRandRange(-180.f, 180.f);
    const FVector Candidate = Origin + Rotation.Vector() * FMath::FRandRange(FadeOutDistance, FadeInDistance);
    for (const auto& Weak : SpawnedList) {
        const auto* Phantom = Weak.Get();
        if (Phantom && FVector::DistSquared(Phantom->GetActorLocation(), Candidate) <= 250000.f) return false;
    }
    auto* Navigation = FNavigationSystem::GetCurrent<UNavigationSystemV1>(GetWorld());
    FNavLocation Projected;
    if (!Navigation || !Navigation->ProjectPointToNavigation(Candidate, Projected)) return false;
    Location = Projected.Location;
    Rotation = FRotator(0.f, (Origin - Location).Rotation().Yaw, 0.f);
    return true;
}

void AMIAPhantomManager::DestroyPhantom() {
    for (const auto& Weak : SpawnedList) {
        if (auto* Phantom = Weak.Get()) Phantom->bPhantomRetirementRequested = true;
    }
    bPhantomGroupActive = false;
}

void AMIAPhantomManager::AddSpawnedPhantom(AMIAPhantomActor* Actor) {
    if (IsValid(Actor)) SpawnedList.AddUnique(Actor);
}


