#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItemMontageIndividualInfo.generated.h"

class UAnimMontage;

USTRUCT(BlueprintType)
struct FMIAHoldingItemMontageIndividualInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* EquipMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* UnequipMontage;
    
    MADEINABYSS_API FMIAHoldingItemMontageIndividualInfo();
};

