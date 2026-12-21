#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "Templates/SubclassOf.h"
#include "MIAHoldingItem_DataAsset.generated.h"

class AMIAHoldingItemBase;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAHoldingItem_DataAsset : public UPrimaryDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<AMIAHoldingItemBase> HoldingItemClass;
    
    UMIAHoldingItem_DataAsset();

};

