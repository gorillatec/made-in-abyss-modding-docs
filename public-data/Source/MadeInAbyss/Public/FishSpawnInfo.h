#pragma once
#include "CoreMinimal.h"
#include "Templates/SubclassOf.h"
#include "FishSpawnInfo.generated.h"

class AMIAFishBase;
class ATargetPoint;

USTRUCT(BlueprintType)
struct FFishSpawnInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<AMIAFishBase> Fish;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ATargetPoint* Point;
    
    MADEINABYSS_API FFishSpawnInfo();
};

