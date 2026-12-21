#pragma once
#include "CoreMinimal.h"
#include "BehaviorTree/BTDecorator.h"
#include "BehaviorTree/BehaviorTreeTypes.h"
#include "MIABTD_LockOnPlayer.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIABTD_LockOnPlayer : public UBTDecorator {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FBlackboardKeySelector Observed;
    
public:
    UMIABTD_LockOnPlayer();

};

