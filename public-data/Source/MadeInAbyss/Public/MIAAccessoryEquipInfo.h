#pragma once
#include "CoreMinimal.h"
#include "ECostumePart.h"
#include "MIAAccessoryEquipInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAAccessoryEquipInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ECostumePart Part;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Index;
    
    FMIAAccessoryEquipInfo();
};

