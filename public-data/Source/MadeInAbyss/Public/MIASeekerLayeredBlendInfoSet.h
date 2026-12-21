#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameplayTagContainer.h"
#include "MIASeekerLayeredBlendInfo.h"
#include "MIASeekerSimilarInfo.h"
#include "MIASeekerLayeredBlendInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASeekerLayeredBlendInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerLayeredBlendInfo> Infos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerSimilarInfo> SimilarInfos;
    
    UMIASeekerLayeredBlendInfoSet();

};

