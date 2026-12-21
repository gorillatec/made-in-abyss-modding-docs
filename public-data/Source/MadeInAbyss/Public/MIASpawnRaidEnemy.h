#pragma once
#include "CoreMinimal.h"
#include "MIASpawnBase.h"
#include "MIASpawnRaidEnemy.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIASpawnRaidEnemy : public AMIASpawnBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<float> SpawnStartTimes;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TerritoryOffset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float FlyHeight;
    
    AMIASpawnRaidEnemy(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsGround();
    
};

