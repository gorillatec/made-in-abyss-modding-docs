#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "EMappingStampType.h"
#include "MIAMarkingStampInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAMarkingStampInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 MapId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector Location;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMappingStampType StampType;
    
    FMIAMarkingStampInfo();
};

