#pragma once
#include "CoreMinimal.h"
#include "MIAItem.h"
#include "MIASyntheticInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIASyntheticInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ResultItemId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 SyntheticId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAItem> Materials;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bMultiple;
    
    FMIASyntheticInfo();
};

