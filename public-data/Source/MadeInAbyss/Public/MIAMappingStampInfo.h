#pragma once
#include "CoreMinimal.h"
#include "MIAMarkingStampInfo.h"
#include "MIAMappingStampInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAMappingStampInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAMarkingStampInfo> StampInfos;
    
    FMIAMappingStampInfo();
};

