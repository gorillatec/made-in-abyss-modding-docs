#pragma once
#include "CoreMinimal.h"
#include "MIANumItem.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIANumItem {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Num;
    
    FMIANumItem();
};

