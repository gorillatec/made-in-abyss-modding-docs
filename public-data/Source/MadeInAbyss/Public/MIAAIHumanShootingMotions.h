#pragma once
#include "CoreMinimal.h"
#include "MIAAIHumanShootingMotions.generated.h"

class UAnimMontage;
class UBlendSpaceBase;

USTRUCT(BlueprintType)
struct FMIAAIHumanShootingMotions {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* Prepare;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* Shot;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* Reload;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpaceBase* AimOffset;
    
    MADEINABYSS_API FMIAAIHumanShootingMotions();
};

