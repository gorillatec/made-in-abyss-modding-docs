#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameplayTagContainer.h"
#include "MIAPlayerCliffStaggerBackInfo.h"
#include "MIAPlayerCliffStaggerBackInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAPlayerCliffStaggerBackInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIAPlayerCliffStaggerBackInfo> Infos;
    
    UMIAPlayerCliffStaggerBackInfoSet();

};

