#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
// Transform is supplied by CoreMinimal.h
#include "EMIASignificanceLevel.h"
#include "MIASignificanceManageable.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIASignificanceManageable : public UInterface {
    GENERATED_BODY()
};

class IMIASignificanceManageable : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void PostSignificance(float OldSignificance, float Significance, bool bUnregistered);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnChangeSignificance(EMIASignificanceLevel Significance);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsSignificanceManaged() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    float CalculateSignificance(const FTransform& InTransform);
    
};

