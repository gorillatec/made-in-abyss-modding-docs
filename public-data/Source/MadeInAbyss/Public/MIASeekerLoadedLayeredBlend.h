#pragma once
#include "CoreMinimal.h"
#include "EMIASeekerLayeredBlendType.h"
#include "MIASeekerLoadedLayeredBlend.generated.h"

class UAnimMontage;
class UBlendSpace1D;

USTRUCT(BlueprintType)
struct FMIASeekerLoadedLayeredBlend {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UBlendSpace1D* IdleBS;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UBlendSpace1D* IdleWalkBS;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UBlendSpace1D* IdleRunBS;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UBlendSpace1D* IdleOverweightBS;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UAnimMontage* BoringIdle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UAnimMontage* Montage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    EMIASeekerLayeredBlendType BlendType;
    
    MADEINABYSS_API FMIASeekerLoadedLayeredBlend();
};

