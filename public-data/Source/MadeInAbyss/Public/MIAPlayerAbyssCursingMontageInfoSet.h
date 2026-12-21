#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameplayTagContainer.h"
#include "MIAPlayerAbyssCursingMontageInfo.h"
#include "MIAPlayerAbyssCursingMontageInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAPlayerAbyssCursingMontageInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIAPlayerAbyssCursingMontageInfo> Infos;
    
    UMIAPlayerAbyssCursingMontageInfoSet();

    UFUNCTION(BlueprintCallable)
    void AutoFillMontageLength();
    
};

