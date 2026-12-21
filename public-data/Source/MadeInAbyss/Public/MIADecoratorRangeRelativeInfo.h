#pragma once
#include "CoreMinimal.h"
#include "EMIADecoratorDirection.h"
#include "MIADecoratorRangeRelativeInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIADecoratorRangeRelativeInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Length;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIADecoratorDirection Direction;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float HalfAngle;
    
    MADEINABYSS_API FMIADecoratorRangeRelativeInfo();
};

