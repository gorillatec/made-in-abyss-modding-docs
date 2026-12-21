#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "MIAHoldingItem_HandgunInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAHoldingItem_HandgunInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAHoldingItem_HandgunInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnTakeBulletFromSubBag(int32 BulletID);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnTakeBulletFromChamber(int32 BulletID);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnSetBulletToChamber();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnPutBulletInSubBag();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnPreReload(bool bChangeBullet, float PlayRate);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnPostReload();
    
};

