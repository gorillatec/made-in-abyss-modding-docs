#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "MIAHoldingItem_FishingRodInterface.generated.h"

class AActor;

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAHoldingItem_FishingRodInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAHoldingItem_FishingRodInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SetPiranha(AActor* piranhaActor);
    
};

