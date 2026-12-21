#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIADataAssetInterface.h"
#include "MIAHoldingItemFoodInfo.h"
#include "MIAHoldingItemInfo.h"
#include "MIAHoldingItemFoodInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAHoldingItemFoodInfoSet : public UDataAsset, public IMIADataAssetInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAHoldingItemInfo BaseInfo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<int32, FMIAHoldingItemFoodInfo> Infos;
    
    UMIAHoldingItemFoodInfoSet();

    UFUNCTION(BlueprintCallable)
    void ExecImport();
    

    // Fix for true pure virtual functions not being implemented
};

