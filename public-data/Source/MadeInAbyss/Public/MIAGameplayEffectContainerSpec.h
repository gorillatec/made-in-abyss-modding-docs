#pragma once
#include "CoreMinimal.h"
#include "Abilities/GameplayAbilityTargetTypes.h"
#include "GameplayEffectTypes.h"
#include "MIAGameplayEffectContainerSpec.generated.h"

USTRUCT(BlueprintType)
struct FMIAGameplayEffectContainerSpec {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayAbilityTargetDataHandle TargetData;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FGameplayEffectSpecHandle> TargetGameplayEffectSpecs;
    
    MADEINABYSS_API FMIAGameplayEffectContainerSpec();
};

