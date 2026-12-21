#pragma once
#include "CoreMinimal.h"
#include "MIASeekerLayeredBlendIndividualInfo.h"
#include "MIASeekerLayeredBlendInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIASeekerLayeredBlendInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerLayeredBlendIndividualInfo Normal;
    
    MADEINABYSS_API FMIASeekerLayeredBlendInfo();
};

