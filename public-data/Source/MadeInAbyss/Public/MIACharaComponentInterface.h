#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "MIACharaComponentInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIACharaComponentInterface : public UInterface {
    GENERATED_BODY()
};

class IMIACharaComponentInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SetHide(bool bHide);
    
};

