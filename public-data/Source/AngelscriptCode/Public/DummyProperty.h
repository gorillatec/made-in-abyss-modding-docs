#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "DummyProperty.generated.h"

UCLASS(Blueprintable)
class UDummyProperty : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool Dummy;
    
    UDummyProperty();

};

