#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "Engine/DataTable.h"
#include "MIAMappingAreaInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAMappingAreaInfo : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 MapNo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector LeftTop;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector Direction;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector RightBottom;
    
    FMIAMappingAreaInfo();
};

