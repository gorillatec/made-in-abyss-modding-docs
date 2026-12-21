#pragma once
#include "CoreMinimal.h"
#include "MIAMenuItemTabInfo.h"
#include "MIAEvacuateItemList.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAEvacuateItemList {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 TabIndex;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAMenuItemTabInfo> TabInfos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<int32> TabIndices;
    
    FMIAEvacuateItemList();
};

