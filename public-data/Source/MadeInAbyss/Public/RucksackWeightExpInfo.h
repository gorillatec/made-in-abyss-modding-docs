#pragma once
#include "CoreMinimal.h"
#include "RucksackWeightExpInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FRucksackWeightExpInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Weight;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Experiences;
    
    FRucksackWeightExpInfo();
};

