#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIAUseItemEffectInfo.generated.h"

class UParticleSystem;

USTRUCT(BlueprintType)
struct FMIAUseItemEffectInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UParticleSystem* ParticleTemplate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName ParticleSpawnSocketName;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag PostEffectTag;
    
    MADEINABYSS_API FMIAUseItemEffectInfo();
};

