#pragma once
#include "CoreMinimal.h"
#include "EMappingPointType.h"
#include "MIAMarkingPointInfo.h"
#include "MIAMarkingInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAMarkingInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMappingPointType MappingPointType;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAMarkingPointInfo> Points;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAMarkingPointInfo> ReservedPoints;
    
    FMIAMarkingInfo();
};

