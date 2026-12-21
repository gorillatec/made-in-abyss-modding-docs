#pragma once
#include "CoreMinimal.h"
#include "MIAPartsMaterialIndividualSourceData.h"
#include "MIAPartsMaterialSourceData.generated.h"

USTRUCT(BlueprintType)
struct FMIAPartsMaterialSourceData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsMaterialIndividualSourceData> Materials;
    
    MADEINABYSS_API FMIAPartsMaterialSourceData();
};

