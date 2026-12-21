#pragma once
#include "CoreMinimal.h"
#include "MIAMarkingInfo.h"
#include "MIAMappingInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAMappingInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAMarkingInfo> MarkingInfos;
    
    FMIAMappingInfo();
};

