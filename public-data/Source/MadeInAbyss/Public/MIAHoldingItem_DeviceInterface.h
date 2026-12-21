#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "MIAHoldingItem_DeviceInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAHoldingItem_DeviceInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAHoldingItem_DeviceInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SwitchOn();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SwitchOff();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnPut();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsSwitchOn() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsExpired() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool CanUse() const;
    
};

