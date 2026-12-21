#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIASeekerComboIndividualInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIASeekerComboIndividualInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag TagAttack;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag TagChargeAttack;
    
    MADEINABYSS_API FMIASeekerComboIndividualInfo();
};

