#pragma once
#include "CoreMinimal.h"
#include "MIAAnimInstanceBase.h"
#include "MIAAnimHumanBase.generated.h"

class AMIACharacterBase;

UCLASS(Blueprintable, NonTransient)
class MADEINABYSS_API UMIAAnimHumanBase : public UMIAAnimInstanceBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IsInAir;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IsMoving;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
    float Speed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float SpeedInterpSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIACharacterBase* OwningCharacter;
    
    UMIAAnimHumanBase();

};

