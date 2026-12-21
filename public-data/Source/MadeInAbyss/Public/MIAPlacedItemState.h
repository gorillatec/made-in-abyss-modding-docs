#pragma once
#include "CoreMinimal.h"
#include "MIAPlacedItemState.generated.h"

USTRUCT(BlueprintType)
struct FMIAPlacedItemState {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 MapNo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Index;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bPicked;
    
    MADEINABYSS_API FMIAPlacedItemState();
};

