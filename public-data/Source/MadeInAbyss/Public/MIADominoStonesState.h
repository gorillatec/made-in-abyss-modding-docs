#pragma once
#include "CoreMinimal.h"
#include "MIADominoStonesState.generated.h"

USTRUCT(BlueprintType)
struct FMIADominoStonesState {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Index;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Direction;
    
    MADEINABYSS_API FMIADominoStonesState();
};

