#pragma once
#include "CoreMinimal.h"
#include "MIASeekerLockOnIndividualInfo.h"
#include "MIASeekerLockOnInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIASeekerLockOnInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerLockOnIndividualInfo Normal;
    
    MADEINABYSS_API FMIASeekerLockOnInfo();
};

