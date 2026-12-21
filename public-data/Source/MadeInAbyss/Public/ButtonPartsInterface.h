#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "ButtonPartsInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UButtonPartsInterface : public UInterface {
    GENERATED_BODY()
};

class IButtonPartsInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool ReflectButtonParts();
    
};

