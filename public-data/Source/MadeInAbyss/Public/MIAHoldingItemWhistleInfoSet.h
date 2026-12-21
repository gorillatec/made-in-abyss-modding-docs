#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "EWhistleRank.h"
#include "MIADataAssetInterface.h"
#include "MIAHoldingItemInfo.h"
#include "MIAHoldingItemWhistleInfo.h"
#include "MIAHoldingItemWhistleInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAHoldingItemWhistleInfoSet : public UDataAsset, public IMIADataAssetInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAHoldingItemInfo BaseInfo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<EWhistleRank, FMIAHoldingItemWhistleInfo> Infos;
    
    UMIAHoldingItemWhistleInfoSet();

    UFUNCTION(BlueprintCallable)
    void ExecImport();
    

    // Fix for true pure virtual functions not being implemented
};

