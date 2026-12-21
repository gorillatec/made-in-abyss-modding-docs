#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItemBase.h"
#include "MIAHoldingItem_FieldScopeBase.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_FieldScopeBase : public AMIAHoldingItemBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ViewScaleMin;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ViewScaleMax;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float InitialViewScale;
    
    AMIAHoldingItem_FieldScopeBase(const FObjectInitializer& ObjectInitializer);

};

