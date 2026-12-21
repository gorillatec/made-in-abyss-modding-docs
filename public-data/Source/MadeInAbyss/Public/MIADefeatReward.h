#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "MIADefeatReward.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIADefeatReward : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Floor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ItemId;
    
    FMIADefeatReward();
};

