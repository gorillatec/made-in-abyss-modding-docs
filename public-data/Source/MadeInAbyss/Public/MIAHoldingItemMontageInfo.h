#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItemMontageIndividualInfo.h"
#include "MIAHoldingItemMontageInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIAHoldingItemMontageInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAHoldingItemMontageIndividualInfo Normal;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAHoldingItemMontageIndividualInfo ClimbWall;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAHoldingItemMontageIndividualInfo Rope;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAHoldingItemMontageIndividualInfo RopeAir;
    
    MADEINABYSS_API FMIAHoldingItemMontageInfo();
};

