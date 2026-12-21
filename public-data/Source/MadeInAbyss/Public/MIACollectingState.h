#pragma once
#include "CoreMinimal.h"
#include "MIACollectingState.generated.h"

USTRUCT(BlueprintType)
struct FMIACollectingState {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 MapNo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Index;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 CollectingState;
    
    MADEINABYSS_API FMIACollectingState();
};

