#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameplayTagContainer.h"
#include "MIAHoldingItemMontageInfo.h"
#include "MIASeekerSimilarInfo.h"
#include "MIAHoldingItemMontageInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAHoldingItemMontageInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIAHoldingItemMontageInfo> Infos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerSimilarInfo> SimilarInfos;
    
    UMIAHoldingItemMontageInfoSet();

};

