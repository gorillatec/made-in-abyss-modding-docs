#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "RecoveryStaminaInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FRecoveryStaminaInfo : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Value;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Recovery;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float PenaltyRecovery;
    
    FRecoveryStaminaInfo();
};

