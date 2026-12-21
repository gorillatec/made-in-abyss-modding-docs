#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIASeekerMeleeAttackMontageInfo.generated.h"

class UAnimMontage;

USTRUCT(BlueprintType)
struct FMIASeekerMeleeAttackMontageInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* NormalChargeAttackMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* FullChargedAttackMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, UAnimMontage*> Montages;
    
    MADEINABYSS_API FMIASeekerMeleeAttackMontageInfo();
};

