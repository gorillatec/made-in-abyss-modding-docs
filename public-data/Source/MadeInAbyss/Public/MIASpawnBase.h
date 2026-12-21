#pragma once
#include "CoreMinimal.h"
// Transform is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "GameFramework/Actor.h"
#include "EnemySizeInfo.h"
#include "SafeSpawnTarget.h"
#include "SpawnEnemyInfo.h"
#include "Templates/SubclassOf.h"
#include "MIASpawnBase.generated.h"

class AMIAEnemyBase;
class ATargetPoint;

UCLASS(Abstract, Blueprintable)
class MADEINABYSS_API AMIASpawnBase : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<TSubclassOf<AMIAEnemyBase>> SpawnEnemies;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 StatusID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bRandomSpawnLocation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<ATargetPoint*> SpawnTargets;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FSafeSpawnTarget> SafeSpawnTargets;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<ATargetPoint*> CheckPoints;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FEnemySizeInfo> EnemySizeInfos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TerritoryRadius;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TerritoryHeight;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bPlayerIsInside;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bSleeping;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bCheckNavMesh;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bCheckCharacter;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bInvokeEvent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bEventBattle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bUseGroundingDirection;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AppearDelayMin;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AppearDelayMax;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bUseBoxTerritory;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bInsideBoxTerritory;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<AMIAEnemyBase*> SpawnedList;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FSpawnEnemyInfo> SpawnStack;
    
public:
    AMIASpawnBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    virtual void KillEnemy(AMIAEnemyBase* Actor);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsTerritoryInside(const FVector& TargetLocation, float Offset) const;
    
protected:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool IsConditionMatch();
    
public:
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetSpawnedNum() const;
    
    UFUNCTION(BlueprintCallable)
    void FoundPlayer(const float DurationTime);
    
protected:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void EventSpawnEnemyActor(AMIAEnemyBase* SpawnedActor);
    
public:
    UFUNCTION(BlueprintCallable)
    void DrawOutlineTransform(const FTransform& Transform, float Duration);
    
    UFUNCTION(BlueprintCallable)
    void DrawOutline(float Duration);
    
protected:
    UFUNCTION(BlueprintCallable)
    bool CheckIsOnNavMesh(FVector Location, FVector& NavLocation);

public:
    const TArray<AMIAEnemyBase*>& GetSpawnedEnemies() const { return SpawnedList; }

public:
    void SetTerritoryBase(FVector Origin) { TerritoryBase = Origin; }

private:
    TOptional<FVector> TerritoryBase;

private:
    bool bPlayerSign = false;

public:
    // The shipping tick samples this separately from bPlayerIsInside.
    void UpdatePlayerSign(const FVector* PlayerLocation);
    bool HasPlayerSign() const { return bPlayerSign; }

private:
    // SDK context for the first native EnemySizeInfos record, absent from reflection.
    TOptional<int32> FirstSpawnEnemyId;
    float LocalFoundPlayerTime = 0.f;

public:
    void SetFirstSpawnEnemyId(int32 Id) { FirstSpawnEnemyId = Id; }
    bool FirstSpawnEnemyIs(int32 Id) const { return FirstSpawnEnemyId.IsSet() && FirstSpawnEnemyId.GetValue() == Id; }
    float GetLocalFoundPlayerTime() const { return LocalFoundPlayerTime; }
    virtual void WakeupSpawner(bool bIsLoad);

private:
    friend class UMIASpawnManager;
};

