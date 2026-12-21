#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "MagneticFieldTraits.h"
#include "MIAGimmickMagneticFieldInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAGimmickMagneticFieldInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAGimmickMagneticFieldInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FMagneticFieldTraits GetMagneticFieldTraits() const;
    
};

