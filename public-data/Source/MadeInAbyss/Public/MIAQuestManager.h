#pragma once
#include "CoreMinimal.h"
#include "MIAOrderQuestInfo.h"
#include "MIAQuestManager.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAQuestManager {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAOrderQuestInfo> OrderQuests;
    
    FMIAQuestManager();
};

