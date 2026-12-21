#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIASeekerAttackParam.h"
#include "MIASeekerMeleeAttackInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIASeekerMeleeAttackInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag Tag;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerAttackParam Param;
    
    MADEINABYSS_API FMIASeekerMeleeAttackInfo();
};

