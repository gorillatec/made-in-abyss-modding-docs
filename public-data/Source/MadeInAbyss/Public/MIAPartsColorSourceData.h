#pragma once
#include "CoreMinimal.h"
#include "MIAPartsColorIndividualSourceData.h"
#include "MIAPartsColorSourceData.generated.h"

USTRUCT(BlueprintType)
struct FMIAPartsColorSourceData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsColorIndividualSourceData> Colors;
    
    MADEINABYSS_API FMIAPartsColorSourceData();
};

