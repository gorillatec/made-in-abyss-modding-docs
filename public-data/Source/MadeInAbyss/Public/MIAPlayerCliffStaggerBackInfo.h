#pragma once
#include "CoreMinimal.h"
#include "MIAPlayerCliffStaggerBackInfo.generated.h"

class UAnimMontage;

USTRUCT(BlueprintType)
struct FMIAPlayerCliffStaggerBackInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* Montage;
    
    MADEINABYSS_API FMIAPlayerCliffStaggerBackInfo();
};

