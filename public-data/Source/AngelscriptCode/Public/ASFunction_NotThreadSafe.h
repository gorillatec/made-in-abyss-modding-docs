#pragma once
#include "CoreMinimal.h"
#include "ASFunction.h"
#include "ASFunction_NotThreadSafe.generated.h"

UCLASS(Blueprintable)
class ANGELSCRIPTCODE_API UASFunction_NotThreadSafe : public UASFunction {
    GENERATED_BODY()
public:
    UASFunction_NotThreadSafe();

};

