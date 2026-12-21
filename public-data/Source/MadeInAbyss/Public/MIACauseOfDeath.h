#pragma once
#include "CoreMinimal.h"
#include "EDeathType.h"
#include "MIACauseOfDeath.generated.h"

USTRUCT(BlueprintType)
struct FMIACauseOfDeath {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EDeathType DeathType;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    MADEINABYSS_API FMIACauseOfDeath();
};

