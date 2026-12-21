#pragma once
#include "CoreMinimal.h"
#include "MIADecoratorRangeInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIADecoratorRangeInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Length;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Direction;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float HalfAngle;
    
    MADEINABYSS_API FMIADecoratorRangeInfo();
};

