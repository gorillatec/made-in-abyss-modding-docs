#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "MIAAlt_AnimMod_NotifyInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAAlt_AnimMod_NotifyInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAAlt_AnimMod_NotifyInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnAddedNotifyEvent();
    
};

