#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "GameplayTagContainer.h"
#include "MIAPlayParticleEffect_OverrideScale.generated.h"

USTRUCT(BlueprintType)
struct FMIAPlayParticleEffect_OverrideScale {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer Tags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector OverrideScale;
    
    MADEINABYSS_API FMIAPlayParticleEffect_OverrideScale();
};

