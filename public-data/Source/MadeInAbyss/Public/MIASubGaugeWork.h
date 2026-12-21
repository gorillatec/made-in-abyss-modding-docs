#pragma once
#include "CoreMinimal.h"
#include "MIASubGaugeWork.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIASubGaugeWork {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float GaugeRate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float GaugeValue;
    
    FMIASubGaugeWork();
};

