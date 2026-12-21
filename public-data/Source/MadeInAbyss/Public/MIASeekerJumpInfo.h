#pragma once
#include "CoreMinimal.h"
#include "MIASeekerJumpBehaviorInfo.h"
#include "MIASeekerJumpInfo.generated.h"

class UAnimMontage;

USTRUCT(BlueprintType)
struct FMIASeekerJumpInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerJumpBehaviorInfo Normal;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* FatalLoopMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* FatalEndMontage;
    
    MADEINABYSS_API FMIASeekerJumpInfo();
};

