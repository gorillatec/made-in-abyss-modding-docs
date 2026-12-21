#pragma once
#include "CoreMinimal.h"
#include "MIAReturnPointInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIAReturnPointInfo {
    GENERATED_BODY()
public:
    MADEINABYSS_API FMIAReturnPointInfo();

public:
    bool bCanSave = false;
    int32 Priority = 0;
};

