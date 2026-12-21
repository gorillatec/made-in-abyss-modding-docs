#pragma once
#include "CoreMinimal.h"
#include "MIASetupItemInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIASetupItemInfo {
    GENERATED_BODY()
public:
    MADEINABYSS_API FMIASetupItemInfo();

public:
    // Native save record fields, for in-memory preview only.
    int32 SetupItemId = 0;
    int32 SetupMapNo = INDEX_NONE;
    int32 SetupActorIndex = 0;
    float SetupTime = 0.f;
};

