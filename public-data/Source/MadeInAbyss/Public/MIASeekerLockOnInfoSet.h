#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameplayTagContainer.h"
#include "MIASeekerLockOnInfo.h"
#include "MIASeekerSimilarInfo.h"
#include "MIASeekerLockOnInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASeekerLockOnInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerLockOnInfo> Infos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerSimilarInfo> SimilarInfos;
    
    UMIASeekerLockOnInfoSet();

};

