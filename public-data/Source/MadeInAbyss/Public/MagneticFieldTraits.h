#pragma once
#include "CoreMinimal.h"
#include "MagneticFieldTraits.generated.h"

USTRUCT(BlueprintType)
struct FMagneticFieldTraits {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Force;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Attenuation;
    
    MADEINABYSS_API FMagneticFieldTraits();
};

