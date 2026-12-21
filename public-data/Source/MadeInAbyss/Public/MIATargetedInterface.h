#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
// Vector is supplied by CoreMinimal.h
#include "MIATargetedInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIATargetedInterface : public UInterface {
    GENERATED_BODY()
};

class IMIATargetedInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FVector GetUnderLocation() const;
    
};

