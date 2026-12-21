#pragma once
#include "CoreMinimal.h"
#include "MIASeekerLockOnIndividualInfo.generated.h"

class UBlendSpace;

USTRUCT(BlueprintType)
struct FMIASeekerLockOnIndividualInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpace* BlendSpace;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpace* BlendSpace_ChargeA;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpace* BlendSpace_ChargeB;
    
    MADEINABYSS_API FMIASeekerLockOnIndividualInfo();
};

