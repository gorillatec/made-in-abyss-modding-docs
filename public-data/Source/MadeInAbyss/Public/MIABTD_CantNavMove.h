#pragma once
#include "CoreMinimal.h"
#include "BehaviorTree/BTDecorator.h"
#include "MIABTD_CantNavMove.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIABTD_CantNavMove : public UBTDecorator {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AcceptableRadius;
    
public:
    UMIABTD_CantNavMove();

};

