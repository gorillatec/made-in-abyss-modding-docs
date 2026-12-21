#pragma once
#include "CoreMinimal.h"
#include "MIASeekerDyingAndDeathIndividualInfo.h"
#include "MIASeekerDyingAndDeathInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIASeekerDyingAndDeathInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerDyingAndDeathIndividualInfo Normal;
    
    MADEINABYSS_API FMIASeekerDyingAndDeathInfo();
};

