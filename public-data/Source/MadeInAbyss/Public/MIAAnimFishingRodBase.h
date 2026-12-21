#pragma once
#include "CoreMinimal.h"
#include "Animation/AnimInstance.h"
#include "MIAApplyCurveInterface.h"
#include "MIAAnimFishingRodBase.generated.h"

UCLASS(Blueprintable, NonTransient)
class MADEINABYSS_API UMIAAnimFishingRodBase : public UAnimInstance, public IMIAApplyCurveInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Yaw;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Pitch;
    
    UMIAAnimFishingRodBase();


    // Fix for true pure virtual functions not being implemented
};

