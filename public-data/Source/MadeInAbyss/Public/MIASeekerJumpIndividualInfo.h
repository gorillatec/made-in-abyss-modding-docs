#pragma once
#include "CoreMinimal.h"
#include "MIASeekerJumpIndividualInfo.generated.h"

class UAnimMontage;

USTRUCT(BlueprintType)
struct FMIASeekerJumpIndividualInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* StartMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* LoopMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* EndMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* StartFromStaggerMontage;
    
    MADEINABYSS_API FMIASeekerJumpIndividualInfo();
};

