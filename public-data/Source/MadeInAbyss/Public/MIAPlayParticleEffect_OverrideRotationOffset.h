#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
#include "GameplayTagContainer.h"
#include "MIAPlayParticleEffect_OverrideRotationOffset.generated.h"

USTRUCT(BlueprintType)
struct FMIAPlayParticleEffect_OverrideRotationOffset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer Tags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FRotator OverrideRotationOffset;
    
    MADEINABYSS_API FMIAPlayParticleEffect_OverrideRotationOffset();
};

