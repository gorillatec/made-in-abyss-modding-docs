#pragma once
#include "CoreMinimal.h"
#include "MIAHitStopParam.generated.h"

USTRUCT(BlueprintType)
struct FMIAHitStopParam {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float HitStopTimeDilation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float HitStopDuration;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bGlobalHitStop;
    
    MADEINABYSS_API FMIAHitStopParam();
};

