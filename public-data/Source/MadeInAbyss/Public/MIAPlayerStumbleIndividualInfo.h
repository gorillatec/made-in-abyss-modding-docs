#pragma once
#include "CoreMinimal.h"
#include "MIAPlayerStumbleIndividualInfo.generated.h"

class UAnimMontage;

USTRUCT(BlueprintType)
struct FMIAPlayerStumbleIndividualInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* Montage;
    
    MADEINABYSS_API FMIAPlayerStumbleIndividualInfo();
};

