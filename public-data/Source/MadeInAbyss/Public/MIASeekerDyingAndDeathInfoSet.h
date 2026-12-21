#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameplayTagContainer.h"
#include "MIASeekerDyingAndDeathInfo.h"
#include "MIASeekerSimilarInfo.h"
#include "MIASeekerDyingAndDeathInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASeekerDyingAndDeathInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerDyingAndDeathInfo> Infos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerSimilarInfo> SimilarInfos;
    
    UMIASeekerDyingAndDeathInfoSet();

};

