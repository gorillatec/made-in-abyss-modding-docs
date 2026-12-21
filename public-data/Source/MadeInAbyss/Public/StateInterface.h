#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "EStateQueueResult.h"
#include "StateInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UStateInterface : public UInterface {
    GENERATED_BODY()
};

class IStateInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnStateTick(float DeltaSeconds);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnStateEnd();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnStateBegin();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    EStateQueueResult GetResult() const;
    
};

