#pragma once
#include "CoreMinimal.h"
#include "ESkillKind.h"
#include "MIASupporterSkillInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIASupporterSkillInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ESkillKind Kind;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Rank;
    
    FMIASupporterSkillInfo();
};

