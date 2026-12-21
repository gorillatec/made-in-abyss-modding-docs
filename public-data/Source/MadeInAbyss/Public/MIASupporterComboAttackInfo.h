#pragma once
#include "CoreMinimal.h"
#include "MIASupporterComboAttackInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIASupporterComboAttackInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Rate;
    
    FMIASupporterComboAttackInfo();
};

