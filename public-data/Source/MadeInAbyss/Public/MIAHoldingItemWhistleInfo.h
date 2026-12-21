#pragma once
#include "CoreMinimal.h"
#include "EWhistleRank.h"
#include "MIAHoldingItemWhistleIndividualInfo.h"
#include "MIAHoldingItemWhistleInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIAHoldingItemWhistleInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EWhistleRank Rank;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAHoldingItemWhistleIndividualInfo Single;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAHoldingItemWhistleIndividualInfo Double;
    
    MADEINABYSS_API FMIAHoldingItemWhistleInfo();
};

