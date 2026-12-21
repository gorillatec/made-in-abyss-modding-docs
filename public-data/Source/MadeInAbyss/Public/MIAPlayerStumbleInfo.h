#pragma once
#include "CoreMinimal.h"
#include "MIAPlayerStumbleIndividualInfo.h"
#include "MIAPlayerStumbleInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIAPlayerStumbleInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerStumbleIndividualInfo Normal;
    
    MADEINABYSS_API FMIAPlayerStumbleInfo();
};

