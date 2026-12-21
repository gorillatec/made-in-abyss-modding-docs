#pragma once
#include "CoreMinimal.h"
#include "MIAAnimInstanceBase.h"
#include "MIAAnimBowBase.generated.h"

class UAnimSequence;

UCLASS(Blueprintable, NonTransient)
class MADEINABYSS_API UMIAAnimBowBase : public UMIAAnimInstanceBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimSequence* IdleAnim;
    
    UMIAAnimBowBase();

};

