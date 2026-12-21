#pragma once
#include "CoreMinimal.h"
#include "MIASeekerMiddleWaistInfo.generated.h"

class UAnimMontage;
class UBlendSpace;

USTRUCT(BlueprintType)
struct FMIASeekerMiddleWaistInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpace* IdleBS;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpace* OverweightBS;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* ToMiddleWaist;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* ToNormal;
    
    MADEINABYSS_API FMIASeekerMiddleWaistInfo();
};

