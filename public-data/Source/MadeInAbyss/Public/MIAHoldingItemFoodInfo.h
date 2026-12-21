#pragma once
#include "CoreMinimal.h"
#include "UObject/SoftObjectPath.h"
#include "MIAHoldingItemFoodInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIAHoldingItemFoodInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ItemId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSoftObjectPath SkeletalMeshPath;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSoftObjectPath StaticMeshPath;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 MotionSetId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bAllowEatWhenClimbing;
    
    MADEINABYSS_API FMIAHoldingItemFoodInfo();
};

