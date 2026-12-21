#pragma once
#include "CoreMinimal.h"
#include "MIASeekerDyingAndDeathIndividualInfo.generated.h"

class UAnimMontage;

USTRUCT(BlueprintType)
struct FMIASeekerDyingAndDeathIndividualInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* MontageKnockdownLoop;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* MontageKnockdownToStandup;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* MontageKnockdownToDead;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* MontageStandingToDead;
    
    MADEINABYSS_API FMIASeekerDyingAndDeathIndividualInfo();
};

