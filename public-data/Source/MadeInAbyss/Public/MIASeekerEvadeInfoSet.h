#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameplayTagContainer.h"
#include "MIASeekerEvadeInfo.h"
#include "MIASeekerSimilarInfo.h"
#include "MIASeekerEvadeInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASeekerEvadeInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerEvadeInfo> Infos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerSimilarInfo> SimilarInfos;
    
    UMIASeekerEvadeInfoSet();

};

