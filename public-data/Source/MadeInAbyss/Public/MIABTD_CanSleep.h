#pragma once
#include "CoreMinimal.h"
#include "BehaviorTree/BTDecorator.h"
#include "MIABTD_CanSleep.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIABTD_CanSleep : public UBTDecorator {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bSkipSneakingCheck;
    
public:
    UMIABTD_CanSleep();

};

