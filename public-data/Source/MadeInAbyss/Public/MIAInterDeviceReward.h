#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "MIAInterDeviceReward.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAInterDeviceReward : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ItemId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Probability;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 DropMax;
    
    FMIAInterDeviceReward();
};

