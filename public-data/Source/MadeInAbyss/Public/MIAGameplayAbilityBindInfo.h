#pragma once
#include "CoreMinimal.h"
#include "Templates/SubclassOf.h"
#include "MIAGameplayAbilityBindInfo.generated.h"

class UGameplayAbility;

USTRUCT(BlueprintType)
struct FMIAGameplayAbilityBindInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UGameplayAbility> GameplayAbilityClass;
    
    MADEINABYSS_API FMIAGameplayAbilityBindInfo();
};

