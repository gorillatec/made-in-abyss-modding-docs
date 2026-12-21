#pragma once
#include "CoreMinimal.h"
#include "MIAAccessoryEquipInfo.h"
#include "MIAEquipCostume.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAEquipCostume {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
    TArray<int32> EquipmentParts;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAAccessoryEquipInfo> Accessories;
    
    FMIAEquipCostume();
};

