#pragma once
#include "CoreMinimal.h"
#include "EMIASeekerLayeredBlendType.h"
#include "MIASeekerLayeredBlendIndividualSubInfo.h"
#include "MIASeekerLayeredBlendIndividualInfo.generated.h"

class UAnimMontage;

USTRUCT(BlueprintType)
struct FMIASeekerLayeredBlendIndividualInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* Montage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIASeekerLayeredBlendType LayeredBlendType;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerLayeredBlendIndividualSubInfo SubInfoF;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerLayeredBlendIndividualSubInfo SubInfoM;
    
    MADEINABYSS_API FMIASeekerLayeredBlendIndividualInfo();
};

