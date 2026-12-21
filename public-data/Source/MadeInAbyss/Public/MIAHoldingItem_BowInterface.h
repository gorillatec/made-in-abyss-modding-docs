#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "MIAHoldingItem_BowInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAHoldingItem_BowInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAHoldingItem_BowInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnPreShot(bool bAimDownSight);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnPostShot(bool bAimDownSight);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnIdleToAim(bool bAimDownSight, float PlayRate);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnEnd(bool bAimDownSight);
    
};

