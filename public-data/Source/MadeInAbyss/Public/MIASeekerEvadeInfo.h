#pragma once
#include "CoreMinimal.h"
#include "MIASeekerEvadeIndividualInfo.h"
#include "MIASeekerEvadeInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIASeekerEvadeInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerEvadeIndividualInfo Land;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerEvadeIndividualInfo Air;
    
    MADEINABYSS_API FMIASeekerEvadeInfo();
};

