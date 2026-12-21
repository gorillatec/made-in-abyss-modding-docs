#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "MIASupporterVoiceInfo.h"
#include "MIASupporterVoiceInfos.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIASupporterVoiceInfos : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIASupporterVoiceInfo> VoiceInfo;
    
    FMIASupporterVoiceInfos();
};

