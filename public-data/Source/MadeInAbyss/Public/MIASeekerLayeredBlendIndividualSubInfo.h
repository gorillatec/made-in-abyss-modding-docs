#pragma once
#include "CoreMinimal.h"
#include "MIASeekerLayeredBlendIndividualSubInfo.generated.h"

class UAnimMontage;
class UBlendSpace1D;

USTRUCT(BlueprintType)
struct FMIASeekerLayeredBlendIndividualSubInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftObjectPtr<UBlendSpace1D> IdleBS1D;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftObjectPtr<UBlendSpace1D> IdleWalkBS;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftObjectPtr<UBlendSpace1D> IdleRunBS;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftObjectPtr<UBlendSpace1D> IdleOverweightBS;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftObjectPtr<UAnimMontage> BoringIdle;
    
    MADEINABYSS_API FMIASeekerLayeredBlendIndividualSubInfo();
};

