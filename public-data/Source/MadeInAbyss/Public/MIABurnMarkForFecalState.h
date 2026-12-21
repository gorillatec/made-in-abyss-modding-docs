#pragma once
#include "CoreMinimal.h"
#include "MIABurnMarkForFecalState.generated.h"

USTRUCT(BlueprintType)
struct FMIABurnMarkForFecalState {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 MapNo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Index;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 FecalState;
    
    MADEINABYSS_API FMIABurnMarkForFecalState();
};

