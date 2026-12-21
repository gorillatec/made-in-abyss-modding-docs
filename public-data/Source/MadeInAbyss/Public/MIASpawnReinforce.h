#pragma once
#include "CoreMinimal.h"
#include "MIASpawnBase.h"
#include "Templates/SubclassOf.h"
#include "MIASpawnReinforce.generated.h"

class AMIAEnemyBase;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIASpawnReinforce : public AMIASpawnBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 StartInhabitNum;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 SpawnMax;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 RefillConditions;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 RefillNum;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<AMIAEnemyBase> RareEnemy;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float RareEnemyRate;
    
    AMIASpawnReinforce(const FObjectInitializer& ObjectInitializer);

};

