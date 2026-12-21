#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameplayTagContainer.h"
#include "MIASeekerMiddleWaistInfo.h"
#include "MIASeekerSimilarInfo.h"
#include "MIASeekerMiddleWaistInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASeekerMiddleWaistInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerMiddleWaistInfo> Infos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerSimilarInfo> SimilarInfos;
    
    UMIASeekerMiddleWaistInfoSet();

};

