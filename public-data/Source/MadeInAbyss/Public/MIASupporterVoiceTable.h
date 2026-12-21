#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "MIASupporterVoiceInfos.h"
#include "MIASupporterVoiceTable.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIASupporterVoiceTable : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIASupporterVoiceInfos> LotTable;
    
    FMIASupporterVoiceTable();
};

