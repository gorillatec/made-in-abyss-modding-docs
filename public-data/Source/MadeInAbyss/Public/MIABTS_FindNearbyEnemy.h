#pragma once
#include "CoreMinimal.h"
#include "BehaviorTree/BTService.h"
#include "BehaviorTree/BehaviorTreeTypes.h"
#include "MIABTS_FindNearbyEnemy.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIABTS_FindNearbyEnemy : public UBTService {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FBlackboardKeySelector Observed;
    
public:
    UMIABTS_FindNearbyEnemy();

};

