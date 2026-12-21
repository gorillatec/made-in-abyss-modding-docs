#pragma once
#include "CoreMinimal.h"
#include "GetSkillExpInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FGetSkillExpInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 TermsId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Num;
    
    FGetSkillExpInfo();
};

