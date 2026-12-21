#pragma once
#include "CoreMinimal.h"
#include "MIAModularCharaSetting.generated.h"

class AMIAAISupporterBase;

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAModularCharaSetting {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftClassPtr<AMIAAISupporterBase> SupporterClass;
    
    FMIAModularCharaSetting();
};

