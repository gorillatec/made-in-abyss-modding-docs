#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIAPlayerStaminaCost.h"
#include "MIAPlayerStaminaParamSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAPlayerStaminaParamSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float RechargeDelayTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerStaminaCost Cost;
    
    UMIAPlayerStaminaParamSet();

};

