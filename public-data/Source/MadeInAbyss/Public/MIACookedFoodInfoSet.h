#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIACookedFoodInfo.h"
#include "MIADataAssetInterface.h"
#include "MIACookedFoodInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIACookedFoodInfoSet : public UDataAsset, public IMIADataAssetInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<int32, FMIACookedFoodInfo> Infos;
    
    UMIACookedFoodInfoSet();

    UFUNCTION(BlueprintCallable)
    void ExecAutoGenerate();
    

    // Fix for true pure virtual functions not being implemented
};

