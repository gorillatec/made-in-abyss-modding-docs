#pragma once
#include "CoreMinimal.h"
#include "MIAGetItemLog.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAGetItemLog {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ItemId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ShowTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bOutFlag;
    
    FMIAGetItemLog();
};

