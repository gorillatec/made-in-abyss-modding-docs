#pragma once
#include "CoreMinimal.h"
#include "MIAPlayerAbyssCursingMontageInfo.generated.h"

class UAnimMontage;
class UBlendSpace;

USTRUCT(BlueprintType)
struct FMIAPlayerAbyssCursingMontageInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UAnimMontage*> Montages;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UBlendSpace*> BlendSpaces;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<float> Lengths;
    
    MADEINABYSS_API FMIAPlayerAbyssCursingMontageInfo();
};

