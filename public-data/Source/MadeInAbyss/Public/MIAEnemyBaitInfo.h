#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "MIAEnemyBaitInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAEnemyBaitInfo : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float BitingTime;
    
    FMIAEnemyBaitInfo();
};

