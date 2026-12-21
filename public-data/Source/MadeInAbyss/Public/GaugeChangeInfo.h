#pragma once
#include "CoreMinimal.h"
#include "GaugeChangeInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FGaugeChangeInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Gauge;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Decrease;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Rise;
    
    FGaugeChangeInfo();
};

