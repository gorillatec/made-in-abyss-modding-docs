#pragma once
#include "CoreMinimal.h"
#include "BehaviorTree/BTDecorator.h"
#include "MIABTD_CheckID.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIABTD_CheckID : public UBTDecorator {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 CharaID;
    
public:
    UMIABTD_CheckID();

};

