#pragma once
#include "CoreMinimal.h"
#include "MIAInformShipState.generated.h"

USTRUCT(BlueprintType)
struct FMIAInformShipState {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 MapNo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Index;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ShipState;
    
    MADEINABYSS_API FMIAInformShipState();
};

