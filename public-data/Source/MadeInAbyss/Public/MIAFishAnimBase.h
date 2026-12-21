#pragma once
#include "CoreMinimal.h"
#include "Animation/AnimInstance.h"
#include "MIAFishAnimBase.generated.h"

class AMIAFishBase;
class UBlendSpaceBase;

UCLASS(Blueprintable, NonTransient)
class MADEINABYSS_API UMIAFishAnimBase : public UAnimInstance {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAFishBase* OwningCharacter;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpaceBase* IdleSwim;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float IdleStartPosition;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float SwimSpeed;
    
    UMIAFishAnimBase();

};

