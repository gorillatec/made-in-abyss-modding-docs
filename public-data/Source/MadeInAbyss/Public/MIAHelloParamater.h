#pragma once
#include "CoreMinimal.h"
#include "MIAHelloParamater.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAHelloParamater {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Level;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<int32> SkillIds;
    
    FMIAHelloParamater();
};

