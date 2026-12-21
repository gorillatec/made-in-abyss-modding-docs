#pragma once
#include "CoreMinimal.h"
#include "MIAQuestTargetInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAQuestTargetInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Num;
    
    FMIAQuestTargetInfo();
};

