#pragma once
#include "CoreMinimal.h"
#include "MIAFacialMorphTargetWeight.generated.h"

USTRUCT(BlueprintType)
struct FMIAFacialMorphTargetWeight {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName TargetName;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Weight;
    
    MADEINABYSS_API FMIAFacialMorphTargetWeight();
};

