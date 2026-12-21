#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "MIADataAssetInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIADataAssetInterface : public UInterface {
    GENERATED_BODY()
};

class IMIADataAssetInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void Import();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void AutoGenerate();
    
};

