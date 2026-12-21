#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "SimpleTextTableRow.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FSimpleTextTableRow : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText Text;
    
    FSimpleTextTableRow();
};

