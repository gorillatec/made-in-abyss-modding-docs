#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "Templates/SubclassOf.h"
#include "MIAPlayerL2R3Ability.generated.h"

class UGameplayAbility;

USTRUCT(BlueprintType)
struct FMIAPlayerL2R3Ability {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UGameplayAbility> ActivateGA;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag AbilityTag;
    
    MADEINABYSS_API FMIAPlayerL2R3Ability();
};

