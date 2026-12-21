#pragma once
#include "CoreMinimal.h"
#include "Animation/AnimNotifies/AnimNotify.h"
#include "MIASocketAndOffset.h"
#include "MIAAN_PhysParticleFxBase.generated.h"

class UParticleSystem;

UCLASS(Abstract, Blueprintable, CollapseCategories)
class MADEINABYSS_API UMIAAN_PhysParticleFxBase : public UAnimNotify {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UParticleSystem*> TypeEffects;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIASocketAndOffset> SocketAndOffsets;
    
    UMIAAN_PhysParticleFxBase();

};

