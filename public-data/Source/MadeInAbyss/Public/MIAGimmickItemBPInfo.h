#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "MIAGimmickItemBPInfo.generated.h"

class AActor;

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAGimmickItemBPInfo : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftClassPtr<AActor> BP;
    
    FMIAGimmickItemBPInfo();
};

