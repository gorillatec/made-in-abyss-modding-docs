#pragma once
#include "CoreMinimal.h"
#include "BehaviorTree/BTDecorator.h"
#include "ESupporterStateEnum.h"
#include "MIABTD_SupporterState.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIABTD_SupporterState : public UBTDecorator {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ESupporterStateEnum State;
    
public:
    UMIABTD_SupporterState();

};

