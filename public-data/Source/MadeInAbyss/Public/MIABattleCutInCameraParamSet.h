#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIABattleCutInCameraParam.h"
#include "MIADataAssetInterface.h"
#include "MIABattleCutInCameraParamSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIABattleCutInCameraParamSet : public UDataAsset, public IMIADataAssetInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FString, FMIABattleCutInCameraParam> Params;
    
    UMIABattleCutInCameraParamSet();

    UFUNCTION(BlueprintCallable)
    void ExecAutoGenerate();
    

    // Fix for true pure virtual functions not being implemented
};

