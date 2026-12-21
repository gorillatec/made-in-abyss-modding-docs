#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameplayTagContainer.h"
#include "MIASeekerDamageReactInfo.h"
#include "MIASeekerSimilarInfo.h"
#include "MIASeekerDamageReactInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASeekerDamageReactInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerDamageReactInfo> Infos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerSimilarInfo> SimilarInfos;
    
    UMIASeekerDamageReactInfoSet();

    UFUNCTION(BlueprintCallable)
    void Sort();
    
};

