#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIAHoldingItemInfo.h"
#include "MIAHoldingItemSimilarInfo.h"
#include "MIAHoldingItemInfoSet.generated.h"

class UMIAHeadLightItemInfoSet;
class UMIAHoldingItemFoodInfoSet;
class UMIAHoldingItemWhistleInfoSet;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAHoldingItemInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAHoldingItemInfo> Infos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAHoldingItemSimilarInfo> SimilarInfos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAHoldingItemFoodInfoSet* FoodInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAHeadLightItemInfoSet* HeadLightInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAHoldingItemWhistleInfoSet* WhistleInfoSet;
    
    UMIAHoldingItemInfoSet();

};

