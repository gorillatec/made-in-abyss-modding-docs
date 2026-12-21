#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAHoldingItemInfo.h"
#include "MIAGA_Player_ClimbUsingItemBase.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_ClimbUsingItemBase : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UMIAGA_Player_ClimbUsingItemBase();

    UFUNCTION(BlueprintCallable)
    void OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnDetachedHoldingItem(const FMIAHoldingItemInfo& prevItemInfo);
    
};

