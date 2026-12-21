#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItem_AppleBase.h"
#include "MIAHoldingItem_FoodBase.generated.h"

class UMIAHoldingItemFoodInfoSet;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_FoodBase : public AMIAHoldingItem_AppleBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAHoldingItemFoodInfoSet* FoodInfoSet;
    
    AMIAHoldingItem_FoodBase(const FObjectInitializer& ObjectInitializer);

};

