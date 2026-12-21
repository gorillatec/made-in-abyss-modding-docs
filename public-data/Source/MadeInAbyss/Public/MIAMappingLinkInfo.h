#pragma once
#include "CoreMinimal.h"
#include "MIAMappingLinkInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAMappingLinkInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 MapId0;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 MapId1;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 MapPoint;
    
    FMIAMappingLinkInfo();
};

