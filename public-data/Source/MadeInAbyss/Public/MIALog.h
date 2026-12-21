#pragma once
#include "CoreMinimal.h"
#include "MIALog.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIALog {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Work;
    
    FMIALog();
};

