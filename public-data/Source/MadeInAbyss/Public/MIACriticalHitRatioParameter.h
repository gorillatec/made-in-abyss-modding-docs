#pragma once
#include "CoreMinimal.h"
#include "MIACriticalHitRatioParameter.generated.h"

USTRUCT(BlueprintType)
struct FMIACriticalHitRatioParameter {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Ratio;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DamageRatio;
    
    MADEINABYSS_API FMIACriticalHitRatioParameter();
};

