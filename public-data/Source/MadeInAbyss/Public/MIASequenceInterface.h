#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "MIASequenceInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIASequenceInterface : public UInterface {
    GENERATED_BODY()
};

class IMIASequenceInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnHideInSequence(bool bHide);
    
};

