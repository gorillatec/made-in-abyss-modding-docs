#include "MIASpawnBase.h"
#include "MIAEnemyBase.h"
#include "MIASingletonObject.h"
#include "MIAAngelScriptLevel.h"
#include "MIAGameInstance.h"
#include "MIASpawnManager.h"
#include "LibSound.h"
#include "NavigationSystem.h"
#include "MIADatabaseFunctionLibrary.h"

AMIASpawnBase::AMIASpawnBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->StatusID = 0;
    this->bRandomSpawnLocation = false;
    this->TerritoryRadius = 1000.00f;
    this->TerritoryHeight = 500.00f;
    this->bPlayerIsInside = false;
    this->bSleeping = true;
    this->bCheckNavMesh = true;
    this->bCheckCharacter = true;
    this->bInvokeEvent = false;
    this->bEventBattle = false;
    this->bUseGroundingDirection = false;
    this->AppearDelayMin = 0.50f;
    this->AppearDelayMax = 1.00f;
    this->bUseBoxTerritory = false;
    this->bInsideBoxTerritory = false;
}

void AMIASpawnBase::KillEnemy(AMIAEnemyBase* Actor) {
    if (!Actor || !SpawnedList.Contains(Actor)) return;
    const auto* Singleton = UMIASingletonObject::GetInstance();
    if (Singleton && Singleton->AngelScriptLevel) {
        Singleton->AngelScriptLevel->EnemyDeathEvent(Tags.Num() ? Tags[0] : NAME_None, Actor->EnemyId);
    }
}

bool AMIASpawnBase::IsTerritoryInside(const FVector& TargetLocation, float Offset) const {
    const auto Delta = TargetLocation - TerritoryBase.Get(GetActorLocation());
    return Delta.Size2D() <= TerritoryRadius + Offset && Delta.Z >= 0.f && Delta.Z <= TerritoryHeight + Offset;
}


int32 AMIASpawnBase::GetSpawnedNum() const {
    int32 Count = 0;
    for (const auto* Enemy : SpawnedList) {
        if (IsValid(Enemy) && !Enemy->GetIsDead()) ++Count;
    }
    return Count;
}

void AMIASpawnBase::FoundPlayer(const float DurationTime) {
    LocalFoundPlayerTime = DurationTime;
    auto* Game = UMIAGameInstance::GetGameInstance();
    auto* Manager = Game ? Game->SpawnManager : nullptr;
    if (!Manager) return;
    if (Manager->FoundPlayerTime == 0.f) ULibSound::PlayReactionVoice(this, ESupporterVoiceKind(14), .5f);
    Manager->FoundPlayerTime = DurationTime;
}


void AMIASpawnBase::DrawOutlineTransform(const FTransform& Transform, float Duration) {
}

void AMIASpawnBase::DrawOutline(float Duration) {
}

bool AMIASpawnBase::CheckIsOnNavMesh(FVector Location, FVector& NavLocation) {
    if (!bCheckNavMesh) return true;
    auto* Nav = FNavigationSystem::GetCurrent<UNavigationSystemV1>(GetWorld());
    if (!Nav) return false;
    int32 Size = 2;
    if (SpawnEnemies.Num() && SpawnEnemies[0]) {
        const int32 FirstId = AMIAEnemyBase::SubclassToEnemyID(SpawnEnemies[0]);
        const auto Monster = UMIADatabaseFunctionLibrary::GetMIAMonsterInfomation(FirstId);
        if (Monster.ID) Size = Monster.AgentSize;
    }
    FNavAgentProperties Agent;
    switch (Size) {
    case 1: Agent.AgentRadius = 50.f; Agent.AgentHeight = 80.f; break;
    case 2: Agent.AgentRadius = 150.f; Agent.AgentHeight = 500.f; break;
    case 3: Agent.AgentRadius = 300.f; Agent.AgentHeight = 1000.f; break;
    default: Agent.AgentRadius = 40.f; Agent.AgentHeight = 200.f; break;
    }
    FNavLocation Projected;
    if (!Nav->ProjectPointToNavigation(Location, Projected, FVector::ZeroVector, &Agent)) return false;
    NavLocation = Projected.Location;
    return true;
}

void AMIASpawnBase::UpdatePlayerSign(const FVector* PlayerLocation) {
    if (bUseBoxTerritory) {
        bPlayerSign = bInsideBoxTerritory;
        return;
    }
    const float Margin = bPlayerSign ? 300.f : 0.f;
    bPlayerSign = false;
    if (!PlayerLocation || SpawnedList.Num() == 0) return;
    const FVector Delta = *PlayerLocation - TerritoryBase.Get(GetActorLocation());
    bPlayerSign = Delta.Z >= 0.f && Delta.Z < TerritoryHeight &&
                  Delta.Size2D() <= TerritoryRadius + Margin;
}

void AMIASpawnBase::WakeupSpawner(bool bIsLoad) {
    // Base preview hook. Subclasses own the actual enemy allocation and save restoration.
    SetActorTickEnabled(true);
    SetActorTickInterval(0.25f);
}
