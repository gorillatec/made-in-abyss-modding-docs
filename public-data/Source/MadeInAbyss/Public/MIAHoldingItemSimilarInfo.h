#pragma once
#include "CoreMinimal.h"
#include "Templates/SubclassOf.h"
#include "MIAHoldingItemSimilarInfo.generated.h"

class AMIAHoldingItemBase;

USTRUCT(BlueprintType)
struct FMIAHoldingItemSimilarInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ItemId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<AMIAHoldingItemBase> ItemClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftClassPtr<AMIAHoldingItemBase> HoldingItemClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 SimilarItemId;
    
    MADEINABYSS_API FMIAHoldingItemSimilarInfo();
};

