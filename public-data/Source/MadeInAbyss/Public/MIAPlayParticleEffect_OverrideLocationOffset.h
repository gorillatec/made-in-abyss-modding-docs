#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "GameplayTagContainer.h"
#include "MIAPlayParticleEffect_OverrideLocationOffset.generated.h"

USTRUCT(BlueprintType)
struct FMIAPlayParticleEffect_OverrideLocationOffset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer Tags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector OverrideLocationOffset;
    
    MADEINABYSS_API FMIAPlayParticleEffect_OverrideLocationOffset();
};

