#pragma once
#include "CoreMinimal.h"
#include "MIAGA_Player_UseItemBase.h"
#include "MIAGA_Player_UseItemWithReuseTimeBase.generated.h"

class AMIAHoldingItemBase;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_UseItemWithReuseTimeBase : public UMIAGA_Player_UseItemBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ReuseTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAHoldingItemBase* RefHoldingItem;
    
    UMIAGA_Player_UseItemWithReuseTimeBase();

};

