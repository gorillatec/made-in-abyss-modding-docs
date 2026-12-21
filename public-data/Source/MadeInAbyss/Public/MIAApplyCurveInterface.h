#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "MIAApplyCurveInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAApplyCurveInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAApplyCurveInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void ApplyCurveFloatValue(const FName& CategoryName, const FName& VariableName, float Value);
    
};

