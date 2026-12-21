#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "GameFramework/Actor.h"
#include "FishSpawnInfo.h"
#include "MIAFishSpawn.generated.h"

class AMIAFishBase;

UCLASS(Abstract, Blueprintable)
class MADEINABYSS_API AMIAFishSpawn : public AActor {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FFishSpawnInfo> FishSpawnInfos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<AMIAFishBase*> SpawnedList;
    
public:
    AMIAFishSpawn(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    AActor* FishOn();
    
    UFUNCTION(BlueprintCallable)
    void FishhookThrown(const FVector Point, const int32 Bait);
    
    UFUNCTION(BlueprintCallable)
    void FishhookCollect();
    
};

