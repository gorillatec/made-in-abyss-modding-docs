#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "MIALocationDescription.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIALocationDescription : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 SubId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText Explanation;
    
    FMIALocationDescription();
};

