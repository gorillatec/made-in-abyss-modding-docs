#pragma once
#include "CoreMinimal.h"
#include "MIASpawnBase.h"
#include "MIASpawnSimple.generated.h"

class AActor;
class ATargetPoint;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIASpawnSimple : public AMIASpawnBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 StartInhabitNum;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 RandomGroup;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 RandomIndex;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bCheckStopRandomSpawn;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bInfiniteSpawn;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<AMIASpawnBase*> ExclusiveSpawners;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ATargetPoint* QTE_PlayLocation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ATargetPoint* QTE_PlayerLocation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<ATargetPoint*> QTE_SupporterLocations;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ATargetPoint* QTE_EnemyLocation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool QTE_DeathMotion;
    
    AMIASpawnSimple(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void PartyLocationReset();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnRejected();
    
    UFUNCTION(BlueprintCallable)
    bool ConvertReinforceToSimple(const AActor* Actor);

public:
    virtual void KillEnemy(AMIAEnemyBase* Actor) override;
};

