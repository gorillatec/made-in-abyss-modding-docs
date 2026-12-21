#pragma once
#include "CoreMinimal.h"
#include "MIASeekerDamageReactIndividualInfo.h"
#include "MIASeekerDamageReactInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIASeekerDamageReactInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerDamageReactIndividualInfo Normal;
    
    MADEINABYSS_API FMIASeekerDamageReactInfo();
};

