#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "LureInfo.h"
#include "MIASpawnManager.generated.h"

class AActor;
class AMIAEnemyBase;
class AMIAGimmickBase;
class AMIASpawnBase;
class AMIASpawnRaidEnemy;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASpawnManager : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<uint32, TWeakObjectPtr<AMIASpawnBase>> SpawnerList;
    
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<TWeakObjectPtr<AMIASpawnRaidEnemy>> RaidSpawnerList;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MapStayTime;
    
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<uint32, FLureInfo> LureInfos;
    
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<TWeakObjectPtr<AMIAGimmickBase>> SmokeCandles;
    
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<TWeakObjectPtr<AMIAEnemyBase>> HidedEnemies;
    
    UMIASpawnManager();

    UFUNCTION(BlueprintCallable)
    void Wakeup(const bool bIsLoad);
    
    UFUNCTION(BlueprintCallable)
    bool SetRaidEnable(const bool bEnable);
    
    UFUNCTION(BlueprintCallable)
    void RemoveLureItem(AMIAGimmickBase* Item);
    
    UFUNCTION(BlueprintCallable)
    void Initialize();
    
    UFUNCTION(BlueprintCallable)
    void HideEnemies(const bool bHide);
    
    UFUNCTION(BlueprintCallable)
    AActor* FindNearbyEnemy(const AActor* Actor);
    
    UFUNCTION(BlueprintCallable)
    void EnemyWasInvited(const AActor* Item, const AMIAEnemyBase* Enemy);

private:
    bool bEnemiesHidden = false;

public:
    float FoundPlayerTime = 0.f;

private:
    static uint32 LureKey(const AActor* Actor);

public:
    // Make the otherwise implicit local player explicit for paired editor fixtures.
    AActor* FindNearbyEnemyFor(const AActor* Actor, const class AMIAPlayerBase* LocalPlayer) const;

private:
    TMap<int32, TArray<TWeakObjectPtr<class AMIASpawnSimple>>> RandomSpawners;
    bool bSpawnersAwake = false;
    bool bRaidEnabled = true;

public:
    void RegisterSpawner(AMIASpawnBase* Spawner);
    bool AreSpawnersAwake() const { return bSpawnersAwake; }
};

