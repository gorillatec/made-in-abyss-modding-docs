#pragma once
#include "CoreMinimal.h"
#include "BehaviorTree/BTService.h"
#include "BehaviorTree/BehaviorTreeTypes.h"
#include "MIABTS_CheckWallTerritory.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIABTS_CheckWallTerritory : public UBTService {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FBlackboardKeySelector IsOutOfMyTerritory;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FBlackboardKeySelector IsPlayerInside;
    
public:
    UMIABTS_CheckWallTerritory();

};

