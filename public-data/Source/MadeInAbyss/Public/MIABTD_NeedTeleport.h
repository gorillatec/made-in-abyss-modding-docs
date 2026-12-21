#pragma once
#include "CoreMinimal.h"
#include "BehaviorTree/BTDecorator.h"
#include "MIABTD_NeedTeleport.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIABTD_NeedTeleport : public UBTDecorator {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float RadiusInRange;
    
public:
    UMIABTD_NeedTeleport();

};

