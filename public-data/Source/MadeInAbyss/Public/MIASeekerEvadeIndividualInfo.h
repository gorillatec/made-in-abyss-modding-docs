#pragma once
#include "CoreMinimal.h"
#include "MIASeekerEvadeIndividualInfo.generated.h"

class UAnimMontage;

USTRUCT(BlueprintType)
struct FMIASeekerEvadeIndividualInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* MontageForward;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* MontageBack;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* MontageLeft;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* MontageRight;
    
    MADEINABYSS_API FMIASeekerEvadeIndividualInfo();
};

