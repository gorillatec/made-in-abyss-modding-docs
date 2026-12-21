#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIASeekerSimilarInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIASeekerSimilarInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag SimilarTag;
    
    MADEINABYSS_API FMIASeekerSimilarInfo();
};

