#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAHoldingItemInfo.h"
#include "MIAGA_Player_ClimbBattleBase.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_ClimbBattleBase : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UMIAGA_Player_ClimbBattleBase();

    UFUNCTION(BlueprintCallable)
    void OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnDetachedHoldingItem(const FMIAHoldingItemInfo& prevItemInfo);
    
};

