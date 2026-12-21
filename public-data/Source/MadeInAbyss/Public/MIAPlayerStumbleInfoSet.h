#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameplayTagContainer.h"
#include "MIAPlayerStumbleInfo.h"
#include "MIASeekerSimilarInfo.h"
#include "MIAPlayerStumbleInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAPlayerStumbleInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIAPlayerStumbleInfo> Infos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerSimilarInfo> SimilarInfos;
    
    UMIAPlayerStumbleInfoSet();

};

