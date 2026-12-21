#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIAHeadLightItemInfo.h"
#include "MIAHeadLightItemInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAHeadLightItemInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAHeadLightItemInfo> HeadLightItemInfos;
    
    UMIAHeadLightItemInfoSet();

    UFUNCTION(BlueprintCallable)
    void Sort();
    
};

