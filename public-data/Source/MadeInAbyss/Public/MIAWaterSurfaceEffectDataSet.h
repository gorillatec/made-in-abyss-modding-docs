#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIAWaterSurfaceEffectData.h"
#include "MIAWaterSurfaceEffectDataSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAWaterSurfaceEffectDataSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float HeightThreshold;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAWaterSurfaceEffectData> EffectDatas;
    
    UMIAWaterSurfaceEffectDataSet();

};

