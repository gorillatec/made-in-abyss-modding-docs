#pragma once
#include "CoreMinimal.h"
#include "UObject/SoftObjectPath.h"
#include "MIAHoldingItemBase.h"
#include "MIAHoldingItemWithAsyncLoadBase.generated.h"

class AMIAGimmickBase;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItemWithAsyncLoadBase : public AMIAHoldingItemBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftClassPtr<AMIAGimmickBase> WantSpawnGimmickClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSoftObjectPath WantLoadObjectPath;
    
    AMIAHoldingItemWithAsyncLoadBase(const FObjectInitializer& ObjectInitializer);

};

