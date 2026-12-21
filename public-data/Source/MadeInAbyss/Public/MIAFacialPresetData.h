#pragma once
#include "CoreMinimal.h"
#include "EMIAFacialPlayMode.h"
#include "EMIAFacialPriority.h"
#include "MIAFacialMorphTargetWeight.h"
#include "MIAFacialPlayData.h"
#include "MIAFacialPresetData.generated.h"

USTRUCT(BlueprintType)
struct FMIAFacialPresetData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIAFacialPriority Priority;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIAFacialPlayMode PlayMode;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAFacialMorphTargetWeight> InitWeights;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAFacialPlayData> PlayDatas;
    
    MADEINABYSS_API FMIAFacialPresetData();
};

