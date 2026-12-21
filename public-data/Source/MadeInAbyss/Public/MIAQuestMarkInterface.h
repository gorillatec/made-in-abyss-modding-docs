#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "MIAQuestMarkInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAQuestMarkInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAQuestMarkInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SetNumber(const int32 Number);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SetMarkRisingLoad(const bool bFlag);
    
};

