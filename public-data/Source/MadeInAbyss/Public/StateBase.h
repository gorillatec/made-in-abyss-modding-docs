#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "StateInterface.h"
#include "StateBase.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UStateBase : public UObject, public IStateInterface {
    GENERATED_BODY()
public:
    UStateBase();


    // Fix for true pure virtual functions not being implemented
};

