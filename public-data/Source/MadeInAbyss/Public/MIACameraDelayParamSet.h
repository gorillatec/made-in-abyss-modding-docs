#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameplayTagContainer.h"
#include "MIACameraDelayParam.h"
#include "MIACameraDelayParamSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIACameraDelayParamSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIACameraDelayParam> Params;
    
    UMIACameraDelayParamSet();

};

