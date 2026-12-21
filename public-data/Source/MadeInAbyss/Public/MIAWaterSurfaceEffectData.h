#pragma once
#include "CoreMinimal.h"
#include "Engine/EngineTypes.h"
#include "MIAWaterSurfaceEffectData.generated.h"

class UParticleSystem;

USTRUCT(BlueprintType)
struct FMIAWaterSurfaceEffectData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TEnumAsByte<EPhysicalSurface> SurfaceType;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UParticleSystem* ShallowFootStepParticle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UParticleSystem* DeepFootStepParticle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UParticleSystem* JumpParticle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UParticleSystem* IdleParticle;
    
    MADEINABYSS_API FMIAWaterSurfaceEffectData();
};

