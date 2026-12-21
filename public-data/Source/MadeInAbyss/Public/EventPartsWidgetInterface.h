#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "EventPartsWidgetInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UEventPartsWidgetInterface : public UInterface {
    GENERATED_BODY()
};

class IEventPartsWidgetInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetShopKind(const uint8 InKind);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetMakingInfo(const bool bInitialize, const bool bCancel, const bool bOrbiting, const bool bEvent);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetActionType(const uint8 InType);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsFacilityBought() const;
    
};

