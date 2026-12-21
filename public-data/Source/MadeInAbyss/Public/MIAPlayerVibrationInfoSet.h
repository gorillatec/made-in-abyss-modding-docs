#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameplayTagContainer.h"
#include "MIAPlayerVibrationInfo.h"
#include "MIAPlayerVibrationInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAPlayerVibrationInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIAPlayerVibrationInfo> Infos;
    
    UMIAPlayerVibrationInfoSet();

    UFUNCTION(BlueprintCallable)
    void Sort();
    
};

