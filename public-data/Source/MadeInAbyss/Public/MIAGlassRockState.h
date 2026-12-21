#pragma once
#include "CoreMinimal.h"
#include "MIAGlassRockState.generated.h"

USTRUCT(BlueprintType)
struct FMIAGlassRockState {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Index;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bDestroyed;
    
    MADEINABYSS_API FMIAGlassRockState();
};

