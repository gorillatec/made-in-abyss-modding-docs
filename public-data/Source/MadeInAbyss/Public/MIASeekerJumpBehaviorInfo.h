#pragma once
#include "CoreMinimal.h"
#include "MIASeekerJumpIndividualInfo.h"
#include "MIASeekerJumpBehaviorInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIASeekerJumpBehaviorInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerJumpIndividualInfo VerticalJump;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerJumpIndividualInfo LongJump;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerJumpIndividualInfo LockOnForwardJump;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerJumpIndividualInfo LockOnBackJump;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerJumpIndividualInfo LockOnLeftJump;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerJumpIndividualInfo LockOnRightJump;
    
    MADEINABYSS_API FMIASeekerJumpBehaviorInfo();
};

