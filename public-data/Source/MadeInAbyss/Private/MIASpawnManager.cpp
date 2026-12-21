#include "MIASpawnManager.h"
#include "MIASpawnBase.h"
#include "MIAEnemyBase.h"
#include "MIAGimmickBase.h"
#include "Misc/Crc.h"
#include "MIASpawnSimple.h"
#include "MIAPlayerBase.h"
#include "Kismet/GameplayStatics.h"
#include "MIAGameInstance.h"
#include "MIASingletonObject.h"
#include "MIAAngelScriptLevel.h"
#include "MIASpawnRaidEnemy.h"
#include "MIASignificanceManagerComponent.h"
#include "MIAGameModeBase.h"

UMIASpawnManager::UMIASpawnManager() {
    this->MapStayTime = 0.00f;
}

void UMIASpawnManager::Wakeup(const bool bIsLoad) {
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (Game && Game->PlayMapNo >= 1 && Game->PlayMapNo <= 50 &&
        Game->EnemyLotteryList.IsValidIndex(Game->PlayMapNo - 1)) {
        const int32 MapIndex = Game->PlayMapNo - 1;
        const auto* Singleton = UMIASingletonObject::GetInstance();
        const auto* Level = Singleton ? Singleton->AngelScriptLevel : nullptr;
        const bool bStop = Level && Level->bStopRandomSpawn;
        TMap<int32, TArray<TWeakObjectPtr<AMIASpawnSimple>>> Groups;
        for (const auto& Pair : RandomSpawners) {
            for (const auto& Weak : Pair.Value) {
                auto* Simple = Weak.Get();
                if (!Simple) continue;
                if (bStop && Simple->bCheckStopRandomSpawn) {
                    Simple->Destroy();
                } else {
                    Groups.FindOrAdd(Pair.Key).Add(Simple);
                }
            }
        }

        // Bits 0..27 hold seven choices. Bit 3 in each nibble marks a depleted group.
        uint32 Lottery = Game->EnemyLotteryList[MapIndex];
        if (!Lottery) {
            for (int32 Group = 0; Group < 7; ++Group) {
                const auto* Choices = Groups.Find(Group);
                if (!Choices || !Choices->Num()) continue;
                const auto* First = (*Choices)[0].Get();
                int32 Highest = First && First->FirstSpawnEnemyIs(0x50a) ? 0 : 1;
                for (const auto& Weak : *Choices) {
                    if (auto* Simple = Weak.Get()) Highest = FMath::Max(Highest, Simple->RandomIndex);
                }
                Highest = FMath::Min(Highest, 7);
                const float Roll = static_cast<float>(FMath::Rand()) * (1.f / RAND_MAX);
                const int32 Choice = FMath::Min(Highest, FMath::TruncToInt(Roll * (Highest + 1)));
                Lottery |= static_cast<uint32>(Choice) << (Group * 4);
            }
            Game->EnemyLotteryList[MapIndex] = Lottery | 0x80000000u;
        }

        for (const auto& Pair : Groups) {
            const uint32 Shift = (static_cast<uint32>(Pair.Key) * 4u) & 31u;
            const uint32 Bits = Game->EnemyLotteryList[MapIndex] >> Shift;
            const int32 Selected = (Bits & 8u) ? INDEX_NONE : static_cast<int32>(Bits & 7u);
            for (const auto& Weak : Pair.Value) {
                auto* Simple = Weak.Get();
                if (!Simple) continue;
                if (Simple->RandomIndex == Selected) {
                    for (auto* Exclusive : Simple->ExclusiveSpawners) {
                        if (IsValid(Exclusive)) Exclusive->Destroy();
                    }
                } else {
                    if (Selected != INDEX_NONE) Simple->OnRejected();
                    if (IsValid(Simple)) Simple->Destroy();
                }
            }
        }
        RandomSpawners.Empty();
    }

    // Dispatch even when the current map does not participate in the lottery.
    TArray<TWeakObjectPtr<AMIASpawnBase>> Spawners;
    SpawnerList.GenerateValueArray(Spawners);
    for (const auto& Weak : Spawners) {
        if (auto* Spawner = Weak.Get()) Spawner->WakeupSpawner(bIsLoad);
    }
    bSpawnersAwake = true;
}

bool UMIASpawnManager::SetRaidEnable(const bool bEnable) {
    const bool bWasEnabled = bRaidEnabled;
    bRaidEnabled = bEnable;
    if (!bEnable) {
        for (const auto& RaidRef : RaidSpawnerList) {
            auto* Raid = RaidRef.Get();
            if (!Raid) continue;
            Raid->SpawnStack.Empty();
            while (Raid->SpawnedList.Num()) {
                auto* Enemy = Raid->SpawnedList.Last();
                if (!IsValid(Enemy)) {
                    Raid->SpawnedList.Pop(false);
                    continue;
                }
                // 0xd93b10 writes health directly before detaching, preventing a live enemy requeue.
                Enemy->CurrentHealth = 0.f;
                Raid->SpawnedList.Remove(Enemy);
                if (Enemy->EnemyController) {
                    auto* Mode = Cast<AMIAGameModeBase>(UGameplayStatics::GetGameMode(Raid));
                    auto* Significance = Mode ? Mode->FindComponentByClass<UMIASignificanceManagerComponent>() : nullptr;
                    if (Significance) Significance->UnregisterObject(Enemy);
                }
                Enemy->Destroy();
            }
        }
    }
    return bWasEnabled;
}

void UMIASpawnManager::RemoveLureItem(AMIAGimmickBase* Item) {
    if (Item) LureInfos.Remove(LureKey(Item));
}

void UMIASpawnManager::Initialize() {
    SpawnerList.Empty();
    RandomSpawners.Empty();
    bSpawnersAwake = false;
    RaidSpawnerList.Empty();
    MapStayTime = 0.f;
    bRaidEnabled = true;
    FoundPlayerTime = 0.f;
    LureInfos.Empty();
    SmokeCandles.Empty();
    bEnemiesHidden = false;
    HidedEnemies.Empty();
}

void UMIASpawnManager::HideEnemies(const bool bHide) {
    if (bEnemiesHidden == bHide) return;
    bEnemiesHidden = bHide;
    if (!bHide) {
        for (const auto& WeakEnemy : HidedEnemies) {
            if (auto* Enemy = WeakEnemy.Get()) Enemy->SetDisable(false);
        }
        HidedEnemies.Empty();
        return;
    }
    for (const auto& Pair : SpawnerList) {
        const AMIASpawnBase* Spawner = Pair.Value.Get();
        if (!Spawner) continue;
        // Disabling an enemy can run Blueprint events. Keep iteration independent of the spawner list.
        const auto Enemies = Spawner->GetSpawnedEnemies();
        for (auto* Enemy : Enemies) {
            if (IsValid(Enemy) && !Enemy->bIsDisabled) {
                HidedEnemies.Add(Enemy);
                Enemy->SetDisable(true);
            }
        }
    }
}

AActor* UMIASpawnManager::FindNearbyEnemy(const AActor* Actor) {
    if (!Actor || !Actor->GetWorld()) return nullptr;
    const auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(Actor,0));
    return FindNearbyEnemyFor(Actor, Player);
}

void UMIASpawnManager::EnemyWasInvited(const AActor* Item, const AMIAEnemyBase* Enemy) {
    if (!Item || !Enemy) return;
    auto* Lure = LureInfos.Find(LureKey(Item));
    if (!Lure || Enemy->LurePriority < Lure->HighestPriority) return;
    Lure->bInvited = true;
    if (Enemy->LurePriority > Lure->HighestPriority) {
        Lure->InvitedEnemies.Reset();
        Lure->HighestPriority = Enemy->LurePriority;
        Lure->GroupId = Enemy->LureGroup;
    }
    Lure->InvitedEnemies.Add(LureKey(Enemy),const_cast<AMIAEnemyBase*>(Enemy));
}

uint32 UMIASpawnManager::LureKey(const AActor* Actor) {
    return Actor ? FCrc::Strihash_DEPRECATED(*Actor->GetName()) : 0;
}

AActor* UMIASpawnManager::FindNearbyEnemyFor(const AActor* Actor, const AMIAPlayerBase* LocalPlayer) const {
    if (!IsValid(Actor) || !IsValid(LocalPlayer)) return nullptr;
    const FVector Origin = Actor->GetActorLocation();
    const FVector PlayerOrigin = LocalPlayer->GetActorLocation();
    // The strict distance gate is applied before enumerating any spawner.
    if (!(FVector::DistSquared(Origin, PlayerOrigin) < 2250000.f)) return nullptr;
    float Nearest = 10000.f;
    AMIAEnemyBase* Result = nullptr;
    for (const auto& Entry : SpawnerList) {
        const auto* Spawner = Entry.Value.Get();
        if (!IsValid(Spawner)) continue;
        const bool Inside = Spawner->IsTerritoryInside(PlayerOrigin, 0.f);
        if (!Inside && !Spawner->IsTerritoryInside(Origin, 500.f)) continue;
        const auto* Simple = Cast<AMIASpawnSimple>(Spawner);
        if (Simple && Simple->RandomGroup >= 0 && !Inside) continue;
        for (auto* Candidate : Spawner->GetSpawnedEnemies()) {
            if (!IsValid(Candidate) || Candidate->GetIsDead() || Candidate->bIsDisabled || Candidate->EnemyId == 1080) continue;
            const float Distance = FVector::Dist(Origin, Candidate->GetActorLocation());
            if (Distance < Nearest) {
                Nearest = Distance;
                Result = Candidate;
            }
        }
    }
    return Result;
}

void UMIASpawnManager::RegisterSpawner(AMIASpawnBase* Spawner) {
    if (!IsValid(Spawner)) return;
    SpawnerList.Add(FCrc::Strihash_DEPRECATED(*Spawner->GetName()), Spawner);
    if (auto* Raid = Cast<AMIASpawnRaidEnemy>(Spawner)) RaidSpawnerList.Add(Raid);
    auto* Simple = Cast<AMIASpawnSimple>(Spawner);
    if (Simple && Simple->RandomGroup >= 0) RandomSpawners.FindOrAdd(Simple->RandomGroup).Add(Simple);
    if (bSpawnersAwake) Spawner->WakeupSpawner(false);
}
