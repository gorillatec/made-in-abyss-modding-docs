#pragma once
#include "CoreMinimal.h"
#include "EMIALockOnMoveType.h"
#include "MIASeekerLockOnMoveStatus.generated.h"

USTRUCT(BlueprintType)
struct FMIASeekerLockOnMoveStatus {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIALockOnMoveType Type;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bInputLever;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bLockOn;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bJumpDodge;
    
    MADEINABYSS_API FMIASeekerLockOnMoveStatus();
};

