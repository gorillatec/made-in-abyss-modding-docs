#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "MIABulletInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIABulletInterface : public UInterface {
    GENERATED_BODY()
};

class IMIABulletInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SetMaxRange(float MaxRange);
    
};

