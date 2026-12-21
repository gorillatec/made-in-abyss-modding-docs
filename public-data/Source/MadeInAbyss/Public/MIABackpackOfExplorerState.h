#pragma once
#include "CoreMinimal.h"
#include "MIABackpackOfExplorerState.generated.h"

USTRUCT(BlueprintType)
struct FMIABackpackOfExplorerState {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 MapNo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Index;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 BackpackState;
    
    MADEINABYSS_API FMIABackpackOfExplorerState();
};

