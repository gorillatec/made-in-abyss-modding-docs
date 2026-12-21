#pragma once
#include "CoreMinimal.h"
#include "Templates/SubclassOf.h"
#include "MIAGameplayEffectContainer.generated.h"

class UGameplayEffect;
class UMIATargetType;

USTRUCT(BlueprintType)
struct FMIAGameplayEffectContainer {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UMIATargetType> TargetType;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<TSubclassOf<UGameplayEffect>> TargetGameplayEffectClasses;
    
    MADEINABYSS_API FMIAGameplayEffectContainer();
};

